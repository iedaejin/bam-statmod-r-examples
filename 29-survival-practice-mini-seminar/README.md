# Session 29 — Survival in Practice

Statistical Modelling (BAM), IE University, Spring 2027 · Prof. Dae-Jin Lee

## How to follow this session

1. **Before class:** read the required texts in [readings.md](readings.md).
2. **Class notes:** Chapter 20, *Censored and survival data* in the [class notes](../class-notes/StatMod-class-notes.pdf) — full derivations, worked R examples and solved exercises.
3. **In class:** open this folder in RStudio (or Positron) and run the scripts below in order. When a slide says *Follow: r-examples/…*, run the matching chunk and compare the output.
4. **After class:** try the problems in [exercises.md](exercises.md). Solutions are discussed in class or released on Blackboard.

## R scripts, in class order

| Script | What it does | Used in the slides |
|---|---|---|
| [`29-mgus2-survival.Rmd`](29-mgus2-survival.Rmd) · [`.R`](29-mgus2-survival.R) | Survival in practice: the mgus2 data | — |

Open `29-survival-practice-mini-seminar.Rproj` first, so that RStudio works inside this folder (never use `setwd()`). Each `.Rmd` has a matching `.R` with the same code: knit the `.Rmd` for a report, or run the `.R` line by line during class.

## References

Cited in the slides. Every entry was checked against Crossref (DOI) or Open Library (ISBN).

**Recommended reading**

- Pawitan, Y. (2001). *In All Likelihood: Statistical Modelling and Inference Using Likelihood*. Oxford University Press. https://doi.org/10.1093/oso/9780198507659.001.0001  
  → Ch. 11 Complex data structure (pp. 297–340)

**Original papers** (optional: where the methods come from)

- Cox, D. R. (1972). Regression Models and Life-Tables. *Journal of the Royal Statistical Society Series B: Statistical Methodology* 34(2), 187–202. https://doi.org/10.1111/j.2517-6161.1972.tb00899.x
- Grambsch, P. M. and Therneau, T. M. (1994). Proportional hazards tests and diagnostics based on weighted residuals. *Biometrika* 81(3), 515–526. https://doi.org/10.1093/biomet/81.3.515

---
[← All sessions](../README.md)
