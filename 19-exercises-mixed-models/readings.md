# Session 19 — Readings

**Topic:** Mixed models in practice: practical case 03, mini-seminar 3 and a warm-up on fixed versus random effects
**Faculty:** Prof. Dae-Jin Lee (`daelee@faculty.ie.edu`)

## Class notes


| Before class | Revisit | After class |
|---|---|---|
| Summaries of Ch. 11–13 | — | Practical case 03 and mini-seminar 3. |

## Revise before class

| Source | Sections | Focus |
|------|----------|-------|
| Slides and exercises of Sessions 15–17 | all | Model, marginal covariance, ML/REML, BLUPs, tests, GLMMs |
| Wood (2017), *Generalized Additive Models*, 2nd ed. | Ch. 2 exercises; Ch. 3.4 | Practice on LMM algebra and GLMM ideas |
| Lab 04 | `lab.qmd` | The R side of every problem |

## Optional

| Text | Sections | Why |
|------|----------|-----|
| Faraway (2016), *Extending the Linear Model with R*, 2nd ed. | Exercises of Ch. 10, 11 and 13 | More applied problems with printed output |
| Diggle, Heagerty, Liang and Zeger (2002), *Analysis of Longitudinal Data*, 2nd ed. | The Sitka spruce examples | Original analyses of the data in Problems 3–5 and 7 |

## What to focus on

1. The decision fixed vs random: population, number of levels, independence of group effects and covariates.
2. $V = ZGZ^\top + \sigma^2 I$ for small designs; ICC; $k_i$.
3. ML vs REML and the boundary mixture in model comparison.
4. Reading `VarCorr` on the data scale; the effect of centring on $\sigma_{b0}$ and $\rho$.
5. Conditional vs marginal GLMM effects.

## Study pack

- `exercises.md` — Problem 1 in class; Problems 2–7 for practice
- R checks: `19-exercise-checks.Rmd`

## Next

**Session 20 — Polynomial and scatterplot smoothing** (Eilers & Marx Ch. 1; Pawitan Ch. 18; Faraway Ch. 9).

## Reading summaries

- [Wood Ch. 2 — Linear mixed models](../15-linear-mixed-models/15-wood-ch2-summary.md)
