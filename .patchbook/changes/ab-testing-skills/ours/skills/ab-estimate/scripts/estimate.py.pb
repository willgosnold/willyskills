#!/usr/bin/env -S uv run --script
# /// script
# requires-python = ">=3.11"
# dependencies = ["numpy", "scipy", "pandas", "pyarrow", "statsmodels"]
# ///
"""Treatment effect, CI and p-value for one metric, with the test its type requires."""

import argparse
import json
import sys

import numpy as np
import pandas as pd
from scipy import stats

p = argparse.ArgumentParser(description=__doc__)
p.add_argument("file", help="CSV or Parquet, one row per randomisation unit (per user for --cluster)")
p.add_argument("--arm", default="arm", help="arm column")
p.add_argument("--control", default="control")
p.add_argument("--treatment", help="treatment arm (default: the only other arm)")
m = p.add_mutually_exclusive_group(required=True)
m.add_argument("--metric", help="per-unit metric column (0/1 columns get a z-test)")
m.add_argument("--ratio", nargs=2, metavar=("NUM", "DEN"), help="per-unit numerator and denominator: delta method")
p.add_argument("--quantile", type=float, help="compare this quantile of --metric (bootstrap BCa)")
p.add_argument("--winsorize", type=float, help="cap at this pooled quantile (metric and covariate)")
p.add_argument("--cap", type=float, help="cap the metric at this value, fixed from history before launch")
p.add_argument("--covariate-cap", type=float, help="cap the covariate at this value, fixed from history")
p.add_argument("--covariate", help="pre-period covariate: regression adjustment (Lin, HC2)")
p.add_argument("--cuped", action="store_true", help="with --covariate: pooled-theta CUPED + Welch instead of Lin")
p.add_argument("--log", action="store_true", help="compare log means; reports %% change in geometric mean")
p.add_argument("--cluster", help="cluster column: analyse at cluster level")
p.add_argument("--by", help="segment column: estimate per segment, BH-adjust across segments")
p.add_argument("--alpha", type=float, default=0.05)
p.add_argument("--resamples", type=int, default=5000)
p.add_argument("--seed", type=int, default=0)
a = p.parse_args()

if a.quantile is not None and (a.ratio or a.covariate or a.log or a.cluster):
    p.error("--quantile combines only with --metric and winsorizing")
if a.ratio and (a.covariate or a.log or a.cluster or a.winsorize or a.cap):
    p.error("--ratio takes no adjustments; winsorize the numerator column beforehand if pre-registered")
if a.cluster and (a.covariate or a.log):
    p.error("--cluster does not combine with --covariate or --log")

df = pd.read_parquet(a.file) if a.file.endswith((".parquet", ".pq")) else pd.read_csv(a.file)
df[a.arm] = df[a.arm].astype(str)
arms = sorted(df[a.arm].unique())
if a.control not in arms:
    p.error(f"control arm {a.control!r} not in {arms}")
treat = a.treatment or ([x for x in arms if x != a.control] + [None])[0]
if treat is None or (a.treatment is None and len(arms) > 2):
    p.error(f"pass --treatment, one of {[x for x in arms if x != a.control]}")
df = df[df[a.arm].isin([a.control, treat])].copy()
df["_T"] = (df[a.arm] == treat).astype(int)
crit = stats.norm.ppf(1 - a.alpha / 2)
notes, flags = [], []
BCA_MAX_N = 20000  # BCa's jackknife is O(n^2); above this per arm use percentile intervals


def flag(code, message):
    """Record a warning; decide.py stops on the codes in its BLOCKING set."""
    if code not in flags:
        flags.append(code)
    notes.append(message)


def rel(diff, mt, mc, vt, vc):
    """Relative lift and its delta-method CI; vt, vc are variances of the arm means."""
    r = diff / mc
    se = np.sqrt(vt / mc**2 + mt**2 * vc / mc**4)
    return r, [r - crit * se, r + crit * se]


def welch(yt, yc):
    nt, nc = len(yt), len(yc)
    mt, mc = yt.mean(), yc.mean()
    vt, vc = yt.var(ddof=1) / nt, yc.var(ddof=1) / nc
    d, se = mt - mc, np.sqrt(vt + vc)
    dof = (vt + vc) ** 2 / (vt**2 / (nt - 1) + vc**2 / (nc - 1))
    tc = stats.t.ppf(1 - a.alpha / 2, dof)
    r, rci = rel(d, mt, mc, vt, vc)
    return dict(method="welch_t", control_value=mc, treatment_value=mt, diff=d, se=se,
                ci=[d - tc * se, d + tc * se], p=2 * stats.t.sf(abs(d / se), dof), relative=r, relative_ci=rci)


def ztest(yt, yc):
    nt, nc = len(yt), len(yc)
    pt, pc = yt.mean(), yc.mean()
    pool = (yt.sum() + yc.sum()) / (nt + nc)
    se0 = np.sqrt(pool * (1 - pool) * (1 / nt + 1 / nc))
    vt, vc = pt * (1 - pt) / nt, pc * (1 - pc) / nc
    d, se = pt - pc, np.sqrt(vt + vc)
    r, rci = rel(d, pt, pc, vt, vc)
    return dict(method="z_test_proportions", control_value=pc, treatment_value=pt, diff=d, se=se,
                ci=[d - crit * se, d + crit * se], p=2 * stats.norm.sf(abs(d / se0)), relative=r, relative_ci=rci)


def ratio_var(x, y):
    n, mx, my = len(x), x.mean(), y.mean()
    cxy = np.cov(x, y, ddof=1)[0, 1] / n
    return x.var(ddof=1) / n / my**2 + mx**2 * y.var(ddof=1) / n / my**4 - 2 * mx * cxy / my**3


def ratio(d):
    t, c = d[d._T == 1], d[d._T == 0]
    num, den = a.ratio
    rt, rc = t[num].sum() / t[den].sum(), c[num].sum() / c[den].sum()
    vt, vc = ratio_var(t[num].to_numpy(float), t[den].to_numpy(float)), ratio_var(c[num].to_numpy(float), c[den].to_numpy(float))
    diff, se = rt - rc, np.sqrt(vt + vc)
    r, rci = rel(diff, rt, rc, vt, vc)
    out = dict(method="delta_method_ratio_of_totals", control_value=rc, treatment_value=rt, diff=diff, se=se,
               ci=[diff - crit * se, diff + crit * se], p=2 * stats.norm.sf(abs(diff / se)), relative=r, relative_ci=rci)
    out["numerator_per_unit"] = welch(t[num].to_numpy(float), c[num].to_numpy(float))
    out["denominator_per_unit"] = welch(t[den].to_numpy(float), c[den].to_numpy(float))
    if out["denominator_per_unit"]["p"] < a.alpha:
        flag("denominator_moved", "denominator moved: read the ratio with its numerator and denominator, not alone")
    return out


def quantile(yt, yc):
    q = a.quantile
    stat = lambda t, c, axis=-1: np.quantile(t, q, axis=axis) - np.quantile(c, q, axis=axis)
    method = "BCa" if max(len(yt), len(yc)) <= BCA_MAX_N else "percentile"
    res = stats.bootstrap((yt, yc), stat, method=method, n_resamples=a.resamples, confidence_level=1 - a.alpha,
                          batch=100, rng=np.random.default_rng(a.seed))
    qt, qc = np.quantile(yt, q), np.quantile(yc, q)
    lo, hi = res.confidence_interval
    return dict(method=f"bootstrap_{method.lower()}_q{q}", control_value=qc, treatment_value=qt, diff=qt - qc,
                se=res.standard_error, ci=[lo, hi], p=None, relative=(qt - qc) / qc,
                relative_ci=[lo / qc, hi / qc], resamples=a.resamples, seed=a.seed)


def adjusted(d, y):
    x = d[a.covariate].astype(float)
    miss = x.isna().to_numpy().astype(float)
    x = x.fillna(x.mean())  # new units: adjustment term 0, same rule in both arms
    if a.covariate_cap is not None:
        x = np.minimum(x, a.covariate_cap)
    elif a.winsorize:
        x = np.minimum(x, x.quantile(a.winsorize))
    x = x.to_numpy()
    T = d._T.to_numpy()
    rho = np.corrcoef(x, y)[0, 1]
    imb = stats.ttest_ind(x[T == 1], x[T == 0], equal_var=False).pvalue
    if imb < 0.001:
        flag("covariate_imbalance", f"covariate imbalanced between arms (p={imb:.2g}): suspect randomisation before trusting any result")
    if a.cuped:
        yw, xw = y.copy(), x.copy()  # pooled within-arm slope: demean by arm so the effect can't leak into theta
        for arm in (0, 1):
            yw[T == arm] -= y[T == arm].mean()
            xw[T == arm] -= x[T == arm].mean()
        theta = (yw @ xw) / (xw @ xw)
        ya = y - theta * (x - x.mean())
        out = welch(ya[T == 1], ya[T == 0])
        out.update(method="cuped_welch", theta=theta)
        raw_c = y[T == 0].mean()
    else:
        import statsmodels.api as sm
        cols = [x - x.mean()]
        if miss.any() and not miss.all():  # missingness indicator as a second covariate
            cols.append(miss - miss.mean())
        Z = np.column_stack(cols)
        fit = sm.OLS(y, sm.add_constant(np.column_stack([T, Z, T[:, None] * Z]))).fit(cov_type="HC2")
        d_, se = fit.params[1], fit.bse[1]
        raw_c = y[T == 0].mean()
        r = d_ / raw_c
        out = dict(method="lin_regression_hc2", control_value=raw_c, treatment_value=raw_c + d_, diff=d_, se=se,
                   ci=[d_ - crit * se, d_ + crit * se], p=fit.pvalues[1], relative=r,
                   relative_ci=[(d_ - crit * se) / raw_c, (d_ + crit * se) / raw_c],
                   slopes={"control": fit.params[2], "treatment": fit.params[2] + fit.params[2 + Z.shape[1]]})
    raw = welch(y[T == 1], y[T == 0])
    out.update(rho=rho, missing_covariate_share=float(miss.mean()), unadjusted={"diff": raw["diff"], "se": raw["se"]}, variance_reduction=1 - (out["se"] / raw["se"]) ** 2)
    out["control_value"] = raw_c
    if abs(out["diff"] - raw["diff"]) > 2 * raw["se"]:
        flag("adjustment_shift", "adjusted estimate far from unadjusted: check the covariate is pre-period and leak-free")
    return out


def cluster(d, y):
    import statsmodels.formula.api as smf
    d = d.assign(_y=y)
    cm = d.groupby([a.cluster, "_T"], as_index=False)._y.mean()
    if cm[a.cluster].duplicated().any():
        p.error("some clusters appear in both arms")
    out = welch(cm[cm._T == 1]._y.to_numpy(), cm[cm._T == 0]._y.to_numpy())
    out["method"] = "cluster_means_welch"
    k = cm.groupby("_T").size().to_dict()
    out["clusters"] = {"control": k.get(0, 0), "treatment": k.get(1, 0)}
    rob = smf.ols("_y ~ _T", d).fit(cov_type="cluster", cov_kwds={"groups": d[a.cluster]})
    mix = smf.mixedlm("_y ~ _T", d, groups=d[a.cluster]).fit()
    out["cluster_robust_ols"] = {"diff": rob.params["_T"], "se": rob.bse["_T"], "p": rob.pvalues["_T"]}
    out["mixed_effects"] = {"diff": mix.params["_T"], "se": mix.bse["_T"], "p": mix.pvalues["_T"]}
    sig = {name: v["p"] < a.alpha for name, v in [("means", out), ("robust", out["cluster_robust_ols"]), ("mixed", out["mixed_effects"])]}
    if len(set(sig.values())) > 1:
        flag("cluster_methods_disagree", f"cluster methods disagree on significance {sig}: trust mixed_effects")
    if min(k.values()) < 30:
        flag("few_clusters", "fewer than 30 clusters per arm: cluster-robust SEs are biased; prefer cluster means or mixed effects")
    return out


def analyse(d):
    out = {}
    if a.ratio:
        out = ratio(d)
    else:
        y = d[a.metric].astype(float).to_numpy()
        if a.cap is not None or a.winsorize:
            capv = a.cap if a.cap is not None else float(np.quantile(y, a.winsorize))
            y = np.minimum(y, capv)
            out_cap = capv
        else:
            out_cap = None
        if a.log:
            if (y <= 0).any():
                p.error("--log needs positive values; split into conversion (0/1) plus log value among converters")
            y = np.log(y)
        T = d._T.to_numpy()
        binary = set(np.unique(y)) <= {0.0, 1.0}
        if a.quantile is not None:
            out = quantile(y[T == 1], y[T == 0])
        elif a.covariate:
            out = adjusted(d, y)
        elif a.cluster:
            out = cluster(d, y)
        elif binary:
            out = ztest(y[T == 1], y[T == 0])
        else:
            out = welch(y[T == 1], y[T == 0])
        if a.log:
            lo, hi = out["ci"]
            out.update(estimand="geometric mean", relative=np.expm1(out["diff"]), relative_ci=[np.expm1(lo), np.expm1(hi)])
        if out_cap is not None:
            out["cap"] = out_cap
    out["n_control"], out["n_treatment"] = int((d._T == 0).sum()), int((d._T == 1).sum())
    return out


def bh(ps):
    idx = sorted(range(len(ps)), key=lambda i: ps[i])
    adj, prev = [0.0] * len(ps), 1.0
    for rank in range(len(ps), 0, -1):
        i = idx[rank - 1]
        prev = min(prev, ps[i] * len(ps) / rank)
        adj[i] = prev
    return adj


head = {"metric": a.metric or f"{a.ratio[0]}/{a.ratio[1]}", "control": a.control, "treatment": treat, "alpha": a.alpha}
if a.by:
    segs = {str(k): analyse(g) for k, g in df.groupby(a.by) if g._T.nunique() == 2}
    keys = [k for k, v in segs.items() if v["p"] is not None]
    for k, adjp in zip(keys, bh([segs[k]["p"] for k in keys])):
        segs[k]["p_bh"] = adjp
    result = {**head, "by": a.by, "segments": segs, "overall": analyse(df)}
    notes.append("segment effects are for explanation and follow-ups; never a ship reason unless pre-registered as must-not-break")
else:
    result = {**head, **analyse(df)}
result["notes"], result["flags"] = notes, flags
json.dump(result, sys.stdout, indent=2, default=lambda o: o.item() if hasattr(o, "item") else float(o))
print()
