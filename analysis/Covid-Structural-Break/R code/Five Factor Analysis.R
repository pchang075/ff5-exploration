library(readxl)
library(glmnet)
library(lmtest)
library(car)

setwd("C:/Users/LEO/Documents")
preData <- read_excel("Data for R/preReturns.xlsx")
postData <- read_excel("Data for R/postReturns.xlsx")

# We care about consumer non durable, durable, tech/software companies, shops. and Healthcare companies

# Regressions

NoDurBC <- lm(NoDur ~ MktRF + SMB + HML + RMW + CMA, data = preData)
NoDurAC <- lm(NoDur ~ MktRF + SMB + HML + RMW + CMA, data = postData)

DurblBC <- lm(Durbl ~ MktRF + SMB + HML + RMW + CMA, data = preData)
DurblAC <- lm(Durbl ~ MktRF + SMB + HML + RMW + CMA, data = postData)

HiTecBC <- lm(HiTec ~ MktRF + SMB + HML + RMW + CMA, data = preData)
HiTecAC <- lm(HiTec ~ MktRF + SMB + HML + RMW + CMA, data = postData)

HlthBC <- lm(Hlth ~ MktRF + SMB + HML + RMW + CMA, data = preData)
HlthAC <- lm(Hlth ~ MktRF + SMB + HML + RMW + CMA, data = postData)

ShopsBC <- lm(Shops ~ MktRF + SMB + HML + RMW + CMA, data = preData)
ShopsAC <- lm(Shops ~ MktRF + SMB + HML + RMW + CMA, data = postData)

# Summary of linear models
summary(HlthAC)
plot(NoDurBC, which = 1)

# Durbin watson test for autoregressive correlation between errors
dwtest(ShopsAC)

# Checking VIF for each model because inherit multicollinearity between factors
# Including Mkt - RF and all of the factors which are linear functions of MKT returns
print(vif(ShopsAC))


# Fitting all the models
coef(ShopsBC)

xBC <- model.matrix(~ MktRF + SMB + HML + RMW + CMA, data = preData)[, -1]

xAC <- model.matrix(~ MktRF + SMB + HML + RMW + CMA, data = postData)[, -1]


# Changes based on the industry
yBC <- preData$HiTec

yAC <- postData$HiTec

# Try Lasso and Ridge Regression to compare which features are most prevalent before and after covid
# In Durable and Healthcare market

# Lasso in Industry before covid
fitBC <- cv.glmnet(xBC, yBC, alpha = 1)
lambdaBC <- fitBC$lambda.min
coef(fitBC, s = "lambda.min")

# Lasso in Industry after covid
fitAC <- cv.glmnet(xAC, yAC, alpha = 1)
lambdaAC <- fitAC$lambda.min
coef(fitAC, s = "lambda.min")

# Code to print out linear model:
print_lm_equation <- function(model, digits = 3) {
  s <- summary(model)
  coefs <- round(coef(model), digits)
  adj_r2 <- round(s$adj.r.squared, digits)
  names <- all.vars(formula(model))
  
  intercept <- coefs[1]
  terms <- paste0(
    ifelse(coefs[-1] >= 0, " + ", " - "),
    abs(coefs[-1]),
    "(",
    names(coefs[-1]),
    ")",
    collapse = ""
  )
  
  cat(sprintf("%s: Y = %s%s | Adj. R^2 = %s\n", names[1], intercept, terms, adj_r2))
}

printModels <- function() {
print_lm_equation(NoDurBC)
cat(print_lm_equation(NoDurAC), "\n")
print_lm_equation(DurblBC)
cat(print_lm_equation(DurblAC), "\n")
print_lm_equation(HiTecBC)
cat(print_lm_equation(HiTecAC), "\n")
print_lm_equation(HlthBC)
cat(print_lm_equation(HlthAC), "\n")
print_lm_equation(ShopsBC)
print_lm_equation(ShopsAC)
}

printModels()



?cv.glmnet

# Fit gets way worse in the Durable market and Healthcare industries post covid
# Fit gets better in the tech industry somehow


# Pre-Covid and Post Covid certain parameters become more and less significant