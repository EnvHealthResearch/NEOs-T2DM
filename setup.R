library(survival)
xs <- c('lnIMI','lnACE','lnCLO','lnTHM','lnTHD','lnDNT','lnNIT','lnIDCT','ln5_OH_IMI','ln6_CINA','lnN_ACE','lnN_THM','lnTHD_A')
fac <- c('Culture_2','Marry_2','Income_2','Smoking_3','Drinking_3','Exercise_3','family_history')
covs <- c('age','BMI',fac,'strata(pair)')
d <- read.csv("Population_analysis_data.csv", check.names=FALSE)
names(d) <- trimws(sub("^\ufeff", "", names(d)))
stopifnot(!anyDuplicated(names(d)))
d$pair <- d[["Pair_ID"]]
d$event <- d[["T2DM-New"]]
d$family_history <- d[["Fam TD"]]
required <- c(xs, fac, "age", "BMI", "Gender", "pair", "event")
stopifnot(all(required %in% names(d)), nrow(d)==820L,
          all(complete.cases(d[required])), all(d$event %in% 0:1),
          all(vapply(d[c(xs, "age", "BMI")],function(x) is.numeric(x) && all(is.finite(x)),logical(1))))
tab <- table(d$pair,d$event)
stopifnot(identical(dim(tab),c(410L,2L)), all(tab==1L))
d[fac] <- lapply(d[fac], factor)
dir.create("results",showWarnings=FALSE)

