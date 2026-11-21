# Session 29 — Exercises

**Topic:** Survival in practice
**Faculty:** Prof. Dae-Jin Lee (`daelee@faculty.ie.edu`)

Notation as in Session 28. A `+` marks a censored time. Exercises 1–4 are for paper;
5–6 need R (`library(survival)`, data `mgus2`, script `29-mgus2-survival.R`).

## Exercise 1 — Kaplan–Meier by hand

Eight patients are followed for months: 3, 5+, 6, 8, 8, 10+, 12, 15+.
(a) Build the Kaplan–Meier table (time, number at risk, deaths, $\hat S(t)$).
(b) What is the estimated median survival time?
(c) Why does the censored patient at 5 months still count in the risk set at 3 months but
not at 6 months?

## Exercise 2 — Reading a Cox model

The adjusted model `coxph(Surv(years, death) ~ sex + age + hgb, data = mgus2)` gives the
coefficients $\hat\beta_{\text{sexM}}=0.4929$, $\hat\beta_{\text{age}}=0.0551$ (per year) and
$\hat\beta_{\text{hgb}}=-0.1488$ (per g/dL).
(a) Give the hazard ratio for 10 years of age and for 2 g/dL of haemoglobin.
(b) Compare a man aged 75 with haemoglobin 11 g/dL with a woman aged 65 with haemoglobin
14 g/dL. What is the hazard ratio?
(c) What does the model assume about this hazard ratio over follow-up time?

## Exercise 3 — Crude and adjusted

The crude hazard ratio of men against women is 1.22; adjusted for age and haemoglobin it is
1.64. Women in the cohort have mean age 71.4 and mean haemoglobin 12.8 g/dL; men 69.7 and 13.8.
Explain why the effect of sex is larger after adjustment.

## Exercise 4 — Score test and log-rank test

Take a Cox model with one binary covariate $x$ (1 = group 1) and no tied death times. At the
$j$-th death let $n_j$ be the number at risk and $n_{1j}$ the number at risk in group 1.
(a) Show that the score at $\beta=0$ is $U(0)=O_1-E_1$, the observed minus the expected number
of deaths in group 1, with $E_1=\sum_jn_{1j}/n_j$.
(b) Show that $I(0)=\sum_jn_{1j}(n_j-n_{1j})/n_j^2$.
(c) Conclude that the score test $U(0)^2/I(0)$ is the log-rank test.

## Exercise 5 — Proportional hazards in `mgus2` (R)

(a) Run `cox.zph()` on the adjusted model. Which covariates show a departure from proportional
hazards?
(b) Refit with `strata()` on age groups (<60, 60–69, 70–79, ≥80). Does the hazard ratio for sex
change?
(c) Fit a time-varying age effect $\beta(t)=b_1+b_2\log t$ with `tt()`. Report the hazard ratio
for 10 years of age at 1, 5 and 10 years. Which remedy would you report, and why?

## Exercise 6 — Is the haemoglobin departure important? (R)

`cox.zph()` gives $p=0.03$ for haemoglobin. Fit a time-varying effect for `hgb` as in
Exercise 5(c) and report the hazard ratio for 2 g/dL at 1, 5 and 10 years. Is the departure
large enough to change the conclusion about haemoglobin?
