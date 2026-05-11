setwd("C:/Users/HP/OneDrive/Desktop")
getwd()
[1] "C:/Users/HP/OneDrive/Desktop"
library(readxl)
  > data <- read_excel("C:/Users/HP/OneDrive/Desktop/Dataset of health insurance portfolio.xlsx")
View(data)
> data$policy_active <- ifelse(is.na(data$date_lapse_insured), 1, 0)
> table(data$policy_active)

0      1 
61530 167181 
data$duration_days <- as.numeric(
       as.Date(data$date_lapse_insured) -
            as.Date(data$date_effect_insured)
   )
logit_model <- glm(
       policy_active ~ C_H + C_GI + C_II + year_effect_insured,
      data = data,
      family = binomial(link = "logit")
   )
> 
  > summary(logit_model)
Call:
  glm(formula = policy_active ~ C_H + C_GI + C_II + year_effect_insured, 
      family = binomial(link = "logit"), data = data)

Coefficients:
  Estimate Std. Error z value Pr(>|z|)    
(Intercept)         65.1207595  0.9539777  68.262  < 2e-16 ***
  C_HH2               -0.2350035  0.0498491  -4.714 2.43e-06 ***
  C_HH3               -0.2611579  0.0494996  -5.276 1.32e-07 ***
  C_HH4               -0.2936171  0.0505937  -5.803 6.50e-09 ***
  C_HH5               -0.4261035  0.0504107  -8.453  < 2e-16 ***
  C_HH6               -0.2469629  0.0482689  -5.116 3.11e-07 ***
  C_GI                 0.0024897  0.0003984   6.248 4.15e-10 ***
  C_II                 0.0032358  0.0003416   9.472  < 2e-16 ***
  year_effect_insured -0.0319790  0.0004743 -67.426  < 2e-16 ***
  ---
  Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

(Dispersion parameter for binomial family taken to be 1)

Null deviance: 247246  on 215478  degrees of freedom
Residual deviance: 239326  on 215470  degrees of freedom
(13232 observations deleted due to missingness)
AIC: 239344

Number of Fisher Scoring iterations: 4
probit_model <- glm(
      policy_active ~ C_H + C_GI + C_II + year_effect_insured,
    data = data,
       family = binomial(link = "probit")
   )
> 
  > summary(probit_model)
Call:
  glm(formula = policy_active ~ C_H + C_GI + C_II + year_effect_insured, 
      family = binomial(link = "probit"), data = data)

Coefficients:
  Estimate Std. Error z value Pr(>|z|)    
(Intercept)         36.0559400  0.5306685  67.944  < 2e-16 ***
  C_HH2               -0.1435786  0.0291066  -4.933 8.10e-07 ***
  C_HH3               -0.1592881  0.0288922  -5.513 3.52e-08 ***
  C_HH4               -0.1783314  0.0295814  -6.028 1.65e-09 ***
  C_HH5               -0.2580702  0.0294965  -8.749  < 2e-16 ***
  C_HH6               -0.1477764  0.0281222  -5.255 1.48e-07 ***
  C_GI                 0.0015106  0.0002391   6.317 2.67e-10 ***
  C_II                 0.0019104  0.0002014   9.483  < 2e-16 ***
  year_effect_insured -0.0176793  0.0002638 -67.013  < 2e-16 ***
  ---
  Signif. codes:  0 ‘***’ 0.001 ‘**’ 0.01 ‘*’ 0.05 ‘.’ 0.1 ‘ ’ 1

(Dispersion parameter for binomial family taken to be 1)

Null deviance: 247246  on 215478  degrees of freedom
Residual deviance: 239504  on 215470  degrees of freedom
(13232 observations deleted due to missingness)
AIC: 239522

Number of Fisher Scoring iterations: 4