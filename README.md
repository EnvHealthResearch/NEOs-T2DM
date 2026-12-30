# NEOs and incident T2DM: analysis code and data

This repository contains the epidemiological analysis scripts for a nested case-control study of urinary neonicotinoid biomarkers and incident type 2 diabetes mellitus (T2DM) in the Henan Rural Cohort Study. The study included 410 incident cases and 410 matched controls.

## Files
| File | Purpose |
|---|---|
| setup.R | Read the shared input, validate matched pairs and define model variables |
| spearman.R | Spearman correlations among the 13 biomarkers |
| clogit.R | Single-pollutant conditional logistic regression |
| rcs.R | Three-knot restricted cubic splines with the median as the reference |
| qgcomp.R | Conditional quantile-mixture estimates and component weights |
| bkmr.R | BKMR, PIPs, response summaries and P4/P5 plots |
| Population_analysis_data.csv | De-identified analysis dataset, one row per participant |

## Run
Install dependencies once in R:

```r
install.packages(c("survival", "Hmisc", "bkmr", "ggplot2"))
```

Set the working directory to the folder containing the scripts and CSV. Each script loads `setup.R` automatically and can be run independently. For example:

```r
source("clogit.R")
source("rcs.R")
source("qgcomp.R")
source("spearman.R")
# Run separately for the full 20,000-iteration analysis:
source("bkmr.R")
```

Outputs are written to `results/`. No descriptive-analysis script is included.

## Notes
The 13 exposure columns beginning with `ln` contain natural logarithms of urinary specific gravity-adjusted concentrations. They are used directly. `Pair_ID` identifies the matched pair, `T2DM-New` indicates case (1) or control (0), and `Fam TD` indicates family history of diabetes.

Conditional models stratify by matched pair and adjust for age, BMI, education, marital status, income, smoking, alcohol consumption, physical activity and family history of diabetes. Sex is constant within pairs. In `results/clogit/single.csv`, `OR` is per one-unit increase in log concentration and `OR_IQR` is per interquartile-range increase. The Benjamini-Hochberg adjustment covers the 13 single-pollutant tests.

The quantile-mixture script sums the coefficients of quartile-coded exposures from a conditional logistic model and uses their covariance matrix for the confidence interval. It does not call the qgcomp package. Positive and negative weights are normalized separately.

BKMR includes sex in addition to the nine covariates and does not stratify by pair. Exposures are standardized. The script specifies 20,000 MCMC iterations (seed 2026). P4/P5 show latent probit estimates, not odds ratios. Plots are saved as PNG and 600 dpi TIFF files. P2/P3/P6 interaction plots are not included.

Software used for code checks: R 4.6.1, survival 3.8.6, Hmisc 5.3.0, bkmr 0.2.2 and ggplot2 4.0.3.
