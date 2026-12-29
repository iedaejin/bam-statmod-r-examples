# Session 29 — Readings

**Topic:** Survival in practice; mini-seminar 8 (Cox partial likelihood)
**Faculty:** Prof. Dae-Jin Lee (`daelee@faculty.ie.edu`)

## Class notes


| Before class | Revisit | After class |
|---|---|---|
| Ch. 20 summary | §20.7–20.9 | Survival practice and mini-seminar 8. |

## Going further (optional)

The class notes are the required reading. The books below are for going further.


| Text | Sections | Focus |
|------|----------|-------|
| Mini-seminar 8 paper, reading version (Blackboard) | all, in the week before | The partial likelihood, its score and information. Exercise 1 is solved in class, by hand |
| Pawitan (2001), *In All Likelihood* | 11.5–11.7 | Censored data, Kaplan–Meier, Cox partial likelihood (revise Session 28) |

## Optional

| Text | Sections | Focus |
|------|----------|-------|
| Therneau & Grambsch (2000), *Modeling Survival Data: Extending the Cox Model*, Springer | Ch. 6 | Testing proportional hazards with scaled Schoenfeld residuals (`cox.zph()`) |
| `survival` package vignette "Using Time Dependent Covariates" | `vignette("timedep", package = "survival")` | The `tt()` and `survSplit()` remedies |
| Grambsch & Therneau (1994), *Biometrika* 81, 515–526 | — | The original paper behind `cox.zph()` |

## What to focus on

1. Running a complete survival analysis on new data: Kaplan–Meier, log-rank, Cox, checks.
2. Why a crude and an adjusted hazard ratio can differ, and in which direction.
3. Telling a statistically significant departure from proportional hazards from an
   important one, and choosing between stratification and a time-varying effect.
4. For Session 30: the final papers of the eight mini-seminars of your section.
