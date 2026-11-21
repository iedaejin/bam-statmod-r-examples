# Session 29 — Survival in practice: the mgus2 data
# Prof. Dae-Jin Lee (daelee@faculty.ie.edu) --- Statistical Modelling (BAM), IE University
# Plain-script version of 29-mgus2-survival.Rmd. Run from this folder: Rscript 29-mgus2-survival.R
## ----setup, message = FALSE---------------------------------------------------
library(survival)
d <- subset(mgus2, !is.na(hgb))   # 13 patients without haemoglobin are dropped
d$years <- d$futime / 12
c(n = nrow(d), deaths = sum(d$death))


## ----km-----------------------------------------------------------------------
km <- survfit(Surv(years, death) ~ sex, data = d)
km                                   # median survival by sex
summary(km, times = c(5, 10))
survdiff(Surv(years, death) ~ sex, data = d)


## ----cox----------------------------------------------------------------------
crude <- coxph(Surv(years, death) ~ sex, data = d)
summary(crude)$conf.int
summary(crude)$sctest                # score test: almost identical to the log-rank test
m <- coxph(Surv(years, death) ~ sex + age + hgb, data = d)
summary(m)
exp(10 * coef(m)["age"])             # hazard ratio for 10 years of age
exp(2 * coef(m)["hgb"])              # hazard ratio for 2 g/dL of haemoglobin
aggregate(cbind(age, hgb) ~ sex, data = d, mean)   # why the sex effect grows


## ----ph-----------------------------------------------------------------------
zph <- cox.zph(m)
zph
plot(zph[2], resid = FALSE)          # the age effect grows with time
abline(h = coef(m)["age"], lty = 2)

# Remedy 1: stratify by age group (no hazard ratio for age, sex effect unchanged)
d$agegrp <- cut(d$age, c(0, 60, 70, 80, Inf), right = FALSE)
ms <- coxph(Surv(years, death) ~ sex + hgb + strata(agegrp), data = d)
exp(coef(ms))

# Remedy 2: a time-varying age effect, beta(t) = b1 + b2 log(t)
mt <- coxph(Surv(years, death) ~ sex + hgb + age + tt(age), data = d,
            tt = function(x, t, ...) x * log(t))
coef(mt)
exp(10 * (coef(mt)["age"] + coef(mt)["tt(age)"] * log(c(1, 5, 10))))

