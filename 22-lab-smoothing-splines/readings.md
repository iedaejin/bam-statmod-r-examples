# Session 22 — Readings

**Topic:** Computer lab: smoothers, regression and smoothing splines, choosing smoothing parameters, comparison and diagnostics (Lab 05)
**Course:** Statistical Modelling (BAM), Spring 2027
**Faculty:** Prof. Dae-Jin Lee (`daelee@faculty.ie.edu`)

Chapter and section numbers refer to the editions listed in the syllabus; other editions may number sections differently.

## Class notes


| Before class | Revisit | After class |
|---|---|---|
| Summaries of Ch. 14–15 | §14.7, §15.4 | Lab and mini-seminars 4–5. |

## Going further (optional)

The class notes are the required reading. The books below are for going further.


| Source | Sections | Focus |
|--------|----------|-------|
| Eilers & Marx (2021), *Practical Smoothing: The Joys of P-splines* | Ch. 2 | Building $B$ and $D_d$, the P-spline normal equations, effective dimension. Compare your `pspline()` with the book's code. |
| Eilers & Marx (2021) | Ch. 3 | Choosing $\lambda$ by cross-validation, GCV and AIC; what to look for in residuals. |
| Lab text | [Lab_05_Smoothing_Splines/lab.qmd](https://github.com/iedaejin/bam-statmod-labs/blob/main/Lab_05_Smoothing_Splines/lab.qmd) | Work through all sections before or during the session. |

## Optional

- Wood (2017), *Generalized Additive Models*, 2nd ed., Section 5.3 (P-splines in `mgcv`, the `bs = "ps"` basis) and the `mgcv` help page `?smooth.construct.ps.smooth.spec` (what `k` and `m` mean).
- Silverman (1985), "Some aspects of the spline smoothing approach to non-parametric curve fitting", *Journal of the Royal Statistical Society, Series B* 47, 1–52: the paper that introduced the motorcycle data, including its discussion of non-constant variance.

## What to focus on

1. Why cross-validation folds must be shuffled on sorted data, and why `predict.loess()` needs `surface = "direct"` inside CV.
2. Computing $\mathrm{edf} = \mathrm{tr}(S)$ for each method and comparing smoothers at equal edf.
3. The P-spline estimator in code, and how to check it against `mgcv` (same knots, same criterion).
4. Reading residual plots for non-constant variance and stating its consequences.

## R

`22-cv-pitfalls.Rmd` and `22-heteroscedasticity.Rmd` go beyond the lab; the second is needed for extension exercise 1.

## Reading summaries

- [Eilers & Marx (1996) — Flexible smoothing with B-splines and penalties](../21-splines/21-eilers-marx-1996-summary.md) (stands in for Eilers & Marx, 2021, Ch. 2–3; in the Session 21 folder)
