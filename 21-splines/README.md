# Session 21 — Splines

Statistical Modelling (BAM), IE University, Spring 2027 · Prof. Dae-Jin Lee

## By the end of this session you should be able to

1. **Construct** truncated power and B-spline bases and **compute** B-spline values with the Cox–de Boor recursion.
2. **Prove** that the minimizer of the penalized criterion with $\int f''^2$ is a natural cubic spline.
3. **Derive** the P-spline estimator, its smoother $S_\lambda$ and $\mathrm{edf} = \mathrm{tr}(S_\lambda)$.
4. **State** and **prove** the polynomial-reproduction and moment properties of the difference penalty, with their conditions.
5. **Choose** $\lambda$ by GCV or AIC and **check** a hand-coded P-spline against `mgcv`.

## How to follow this session

1. **Before class:** read the required texts in [readings.md](readings.md).
2. **Class notes:** Chapter 15, *Splines and penalized splines* in the [class notes](../class-notes/StatMod-class-notes.pdf) — full derivations, worked R examples and solved exercises.
3. **In class:** open this folder in RStudio (or Positron) and run the scripts below in order. When a slide says *Follow: r-examples/…*, run the matching chunk and compare the output.
4. **Lab:** [Lab_05_Smoothing_Splines](https://github.com/iedaejin/bam-statmod-labs/tree/main/Lab_05_Smoothing_Splines) — work through `lab.qmd`, then submit the `.txt` from `tutorial.Rmd` on Blackboard before the next session.
5. **After class:** try the problems in [exercises.md](exercises.md). Solutions are discussed in class or released on Blackboard.
6. **Problem set of this block:** [PS5-smoothing](../problem-sets/PS5-smoothing.pdf) — theory, R and interpretation; deadline and solutions on Blackboard.

## R scripts, in class order

| Script | What it does | Used in the slides |
|---|---|---|
| [`21-regression-splines.Rmd`](21-regression-splines.Rmd) · [`.R`](21-regression-splines.R) | Regression splines: truncated powers, bs() and ns() | Worked example 2 (R): how many knots? |
| [`21-smoothing-splines.Rmd`](21-smoothing-splines.Rmd) · [`.R`](21-smoothing-splines.R) | Smoothing splines and penalized truncated power splines | Smoothing splines on `mcycle` |
| [`21-bsplines-psplines.Rmd`](21-bsplines-psplines.Rmd) · [`.R`](21-bsplines-psplines.R) | B-splines and P-splines from scratch | Worked example 5 (R): P-spline on `mcycle`; Worked example 6 (R): hand-coded P-spline against `mgcv` |

Open `21-splines.Rproj` first, so that RStudio works inside this folder (never use `setwd()`). Each `.Rmd` has a matching `.R` with the same code: knit the `.Rmd` for a report, or run the `.R` line by line during class.

## Reading summaries

Study guides to the recommended readings: what each chapter says, the key results in course notation, and questions to check yourself. They point you to the book; they do not replace it.

- [Wood Ch. 5 — Smoothers](21-wood-ch5-summary.md)
- [Wood Ch. 4 — Introducing GAMs](../23-gams-intro/23-wood-ch4-summary.md)
- [Eilers & Marx (1996) — Flexible smoothing with B-splines and penalties](21-eilers-marx-1996-summary.md) (stands in for Eilers & Marx, 2021, Ch. 2–3)
- [Pawitan Ch. 18 — Nonparametric smoothing](../20-polynomial-scatterplot-smoothing/20-pawitan-ch18-summary.md) (in the Session 20 folder)

## References

Cited in the slides. Every entry was checked against Crossref (DOI) or Open Library (ISBN).

**Recommended reading**

- Eilers, P. H. C. and Marx, B. D. (2021). *Practical Smoothing: The Joys of P-splines*. Cambridge University Press. https://doi.org/10.1017/9781108610247  
  → Ch. 2 Bases, penalties, and likelihoods (pp. 6–35); Ch. 3 Optimal smoothing in action (pp. 36–58)
- Wood, S. N. (2017). *Generalized Additive Models: An Introduction with R*, 2nd ed. Chapman and Hall/CRC. https://doi.org/10.1201/9781315370279  
  → Ch. 4 Introducing GAMs (pp. 161–194); Ch. 5 Smoothers (pp. 195–248)

**Original papers** (optional: where the methods come from)

- Craven, P. and Wahba, G. (1978). Smoothing noisy data with spline functions: Estimating the correct degree of smoothing by the method of generalized cross-validation. *Numerische Mathematik* 31(4), 377–403. https://doi.org/10.1007/bf01404567
- Eilers, P. H. C. and Marx, B. D. (1996). Flexible smoothing with B-splines and penalties. *Statistical Science* 11(2), 89–121. https://doi.org/10.1214/ss/1038425655
- Reinsch, C. H. (1967). Smoothing by spline functions. *Numerische Mathematik* 10(3), 177–183. https://doi.org/10.1007/bf02162161

---
[← All sessions](../README.md)
