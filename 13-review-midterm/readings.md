# Session 13 — Readings

**Course:** Statistical Modelling (BAM), IE University — Spring 2027
**Faculty:** Prof. Dae-Jin Lee (`daelee@faculty.ie.edu`)

Chapter and section numbers refer to the editions listed in the syllabus; other editions may number sections differently.

## Class notes


| Before class | Revisit | After class |
|---|---|---|
| Summaries of Ch. 1–10 | — | Exercises of Ch. 1–10. |

## Going further (optional)

Revision uses the class-notes summaries. The books below are for going further.


| Source | Sections | Focus |
|---|---|---|
| Pawitan (2001), *In All Likelihood* | Ch. 2 (likelihood), Ch. 3 (likelihood intervals and tests), Ch. 9 (large-sample results: Wald, score, LR) | Observed vs expected information; why the three tests differ in small samples |
| Faraway (2014), *Linear Models with R*, 2nd ed. | Ch. 2 (estimation), Ch. 3 (inference), Ch. 4 (prediction), Ch. 10 (model selection) | $\hat\beta$, $\mathrm{Var}(\hat\beta)$, $t$ and $F$ tests, AIC/BIC |
| Wood (2017), *Generalized Additive Models*, 2nd ed. | Sec. 3.1 (GLM theory: exponential family, IRLS, deviance), Sec. 3.2 (GLM inference) | $b'(\theta)$, $V(\mu)$, IRLS weights, deviance and $\phi$ |

## Practice

- `13-practice-problems` (handed out on Blackboard) and `../mock-midterm/mock-midterm-2027.pdf` — mock midterm A (5 problems, 100 points, 2 hours). Do it under exam conditions.
- `13-practice-problems-mixed.md` and `../mock-midterm/mock-midterm-2027-mixed.pdf` — mock midterm B: complete booklet with cover grid, justified MCQ, tables, plots and open-ended questions. A spare Part A grid is `../mock-midterm/mock-midterm-2027-mixed-bubble.pdf`.
- The exercise sessions: `08-exercises-linear-models/exercises.md` and `12-exercises-glm/exercises.md`.
- Further practice problems are distributed in class.

## Optional

- Pawitan (2001), Ch. 4 (basic models and simple applications) and Ch. 6 (regression models) for more likelihood examples.
- Faraway (2014), Ch. 6 (diagnostics) if residual plots and Cook's distance are still unclear.

## What to focus on

1. Interpret a fitted likelihood: estimate, interval, and the three tests, including when they disagree.
2. Read `summary(lm)` and `summary(glm)` output line by line, including interactions, confounding and offsets.
3. Justify a model choice with a nested test, AIC/BIC and a diagnostic plot.
4. Turn a coefficient into an odds ratio, a rate ratio or a predicted mean, and say what the number does not mean.
