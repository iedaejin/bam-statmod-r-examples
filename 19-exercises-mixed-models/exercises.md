# Session 19 — Exercises

**Faculty:** Prof. Dae-Jin Lee (`daelee@faculty.ie.edu`)

Problem 1 is done in class, in groups of three at the board, with no software. Problems 2–7 are for practice after class; the R checks reproduce every number. Notation: groups $i$, observations $j$; $y = X\beta + Zb + \varepsilon$, $b\sim N(0,G)$, $V = ZGZ^\top + \sigma^2 I$; ICC $=\sigma_b^2/(\sigma_b^2+\sigma^2)$; random-intercept shrinkage $k_i = n_i\sigma_b^2/(n_i\sigma_b^2+\sigma^2)$.

Data for Problems 3–5 and 7: `MASS::Sitka` — growth of 79 Sitka spruce trees, 54 grown in ozone-enriched chambers and 25 controls, each measured 5 times in 1988 (days 152, 174, 201, 227 and 258 of the year). The response `size` is $\log(\text{height}\times\text{diameter}^2)$, a log volume index. We use `month = Time / 30` (months since 1 January; the data cover months 5.1 to 8.6) and the factor `treat` (control, ozone). Data for Problem 6: `MASS::bacteria` — 220 tests for *H. influenzae* in 50 children with otitis media, weeks 0–11, treatment placebo / drug / drug+ (drug with compliance encouragement).

## Problem 1 — Fixed or random?

For each study, should the factor in *italics* be fixed or random? Justify, and state the assumption you make.

(a) Reading scores of 2 000 pupils in 60 *schools* drawn at random from a region; a new teaching method is randomised within schools.
(b) Crop yield under 4 *fertilisers*, each applied to 10 plots.
(c) Monthly sales of 200 *shops*; shops in richer areas were more likely to receive a marketing campaign (the covariate of interest).
(d) Pain scores of 30 *patients*, each measured under 3 *treatments* in random order.
(e) Productivity in 3 *factories* of one company; management asks which factory is best.

## Problem 2 — $Z$, $G$ and $V$ for a small design

Three classes with 2, 3 and 1 students; $y_{ij} = \beta_0 + \beta_1x_{ij} + b_{0i} + \varepsilon_{ij}$, $\sigma_b^2 = 4$, $\sigma^2 = 12$.

(a) Write $Z$ ($6\times 3$) and $G$, and compute $V$.
(b) Give the ICC and the shrinkage factor of each class. Which class's BLUP is shrunk most?
(c) Add a random slope with $G_i = \begin{pmatrix}4 & -1\\ -1 & 1\end{pmatrix}$ and measure one class at $x = 0, 1, 2$. Compute $V_i$. At which $x$ is $\Var(y_{ij})$ smallest?
(d) Why is $V$ block diagonal? Give a design that would break this.

## Problem 3 — ICC and BLUP by hand

`lmer(size ~ month + treat + (1 | tree))` (REML) gives $\hat\sigma_b^2 = 0.3696$, $\hat\sigma^2 = 0.0392$, $\hat\beta = (2.41758,\ 0.38056,\ -0.21116)$ for (intercept, month, treatozone).

(a) Compute and interpret the ICC.
(b) Compute the shrinkage factor ($n_i = 5$). What would it be if each tree had been measured only twice?
(c) Control tree 64 has mean size 3.040 over its five measurements (mean month $1012/150 = 6.747$). Compute its raw deviation $\bar y_{i\cdot} - \bar x_{i\cdot}^\top\hat\beta$ and its BLUP.

## Problem 4 — Comparing structures

| Model | Fit | npar | logLik | AIC |
|---|---|---|---|---|
| `m_ri`: `size ~ month + treat + (1 | tree)` | REML | 5 | −78.97 | 167.94 |
| `m_rs`: `size ~ month + treat + (month | tree)` | REML | 7 | −59.11 | 132.22 |
| `m_ml1`: `size ~ month + treat + (1 | tree)` | ML | 5 | −72.30 | 154.60 |
| `m_ml0`: `size ~ month + (1 | tree)` | ML | 4 | −73.32 | 154.65 |

(a) Test the random slope. Give $T$, the reference distribution and an approximate p-value ($P(\chi^2_1 > 39.72) = 2.9\times10^{-10}$, $P(\chi^2_2 > 39.72) = 2.4\times10^{-9}$). Why may REML fits be used?
(b) Test the effect of `treat` ($P(\chi^2_1 > 2.04) = 0.153$). Which fits do you use, and why?
(c) A student compares the two REML fits with and without `treat` and gets $T = 0.04$. What is wrong?
(d) Which random-effects structure does AIC prefer?

## Problem 5 — Reading `lmer` output

`lmer(size ~ month + treat + (month | tree))`: $\hat\sigma_{b0} = 0.826$, $\hat\sigma_{b1} = 0.0811$, $\hat\rho = -0.67$, $\hat\sigma = 0.163$; fixed effects 2.421 (se 0.145), month 0.381 (0.011), treatozone −0.216 (0.149). With `I(month - 7)` instead of `month`: intercept SD 0.610, slope SD 0.0811, correlation 0.02, same log-likelihood.

(a) Interpret the fixed effects of `month` and `treatozone`. Since `size` is on the log scale, give each as a percentage change in the volume index.
(b) Give the range of growth rates (per month, on the log scale) expected for about 95% of trees.
(c) Explain why centring `month` changes the intercept SD and the correlation. Which parametrisation is easier to interpret?
(d) `size ~ month * treat + (month | tree)` (ML) gives `month` 0.424 and `month:treatozone` −0.064 (se 0.023); the LRT against the ML refit of `m_rs` gives $T = 7.49$. Interpret, and give the growth rate of the ozone trees.

## Problem 6 — Reading `glmer` output

`glmer(y ~ trt + I(week > 2) + (1 | ID), family = binomial, data = bacteria)`: $\hat\sigma_b^2 = 1.543$; fixed effects: intercept 3.548, `trtdrug` −1.367 (se 0.677), `trtdrug+` −0.783 (0.683), `I(week > 2)TRUE` −1.599 (0.476).

(a) Interpret $e^{-1.367}$ for a given child.
(b) Approximate the population-averaged odds ratio for `drug`.
(c) A `glm()` ignoring `ID` gives −1.119 for `trtdrug`. Is that a contradiction?

## Problem 7 — Diagnostics

For `m_ri`, draw: (a) standardised conditional residuals against fitted values, coloured by treatment; (b) a normal QQ plot of these residuals; (c) a normal QQ plot of the 79 predicted intercepts. (R checks, Problem 7.)

(a) What does each panel check, and at which level of the model?
(b) The most extreme residual (4.4) belongs to ozone tree 15 at day 152. Its sizes are 4.60, 4.08, 4.17, 4.35 and 4.59 on the five days. What would you do?
(c) By measurement day, the mean residual is −0.11, 0.04, 0.09, 0.11, −0.12 and the residual SD is 0.21, 0.11, 0.10, 0.13, 0.16. By treatment, the residual SDs are 0.180 (control) and 0.177 (ozone). Which assumptions fail, and how could the model be extended?
