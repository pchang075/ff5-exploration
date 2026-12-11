# Problem and Motivation

  

The Fama French five factor model is a successful linear model for fitting/explaining

historical stock returns across a wide variety of stocks/portfolios in the U.S. The factors

in this model are summaries of returns across the entire market (generally all stocks

listed on the NASDAQ or NYSE during a specific period of time) and have economic

interpretations that can be used to explain expected returns in various industries.

  

The five factor model builds on simpler linear models such as the CAPM that relates

industry returns to market risk, which is the difference between the value weighted

return of all stocks in the market over a given period (daily, weekly monthly) to a so

called risk free rate like the treasury bill rate over that same period. The market risk

factor expresses the expected return you can make if you invest in the market

compared to a safer financial product like a treasury bill.

  

Building on the CAPM model, we get the Fama French three factor model that adds two

terms: Small minus Big (SMB) which is the return spread of small-cap stocks over large-

cap stocks, and the High minus Low (HML) factor which expresses the return spread of

high book-to-market stocks (value) to low book-to-market stocks (growth). The three

factor model is a good fit for historical returns as measured by adjusted R^2 (as high as

90-95%) but cannot explain patterns in returns related to metrics like profitability and

investment.

  

To fix these issues the Fama French five factor model was developed. It is an extension

of the three factor model that adds Robust minus Weak (RMW) and Conservative minus

Aggressive factors to the model. RMW is a profitability factor comparing return spread

between stocks with robust operating profitability to those with weak operating

profitability. CMA is an investment factor comparing stocks with conservative asset

growth to those with aggressive asset growth. This model shares the same quality fit as

the Fama French three factor model but has more economic utility in explaining returns

than the three factor model.

  

Over long time periods (multiple decades) the Fama French five factor model has had

empirical success in fitting returns, but I was curious to see if the model responded well

in the shorter term (roughly 10 years or so) to large structural breaks. The covid-19

pandemic led to large shifts in every facet of life including the stock market. For this

project I investigated the consequences of this covid structural break in major consumer

markets using the fama french five factor model. In particular, I wanted to check whether

the fama french five factor model is still a good model for fitting the data before vs. after

the pandemic, and if it still is, what factors became more important or less important in

explaining returns in those industries pre and post pandemic.

  

# Methodology

  

For the analysis we used monthly return data from the Fama French data library

which contains daily, weekly, and monthly data on industry returns and the fama

from 1926 to September 2026. We split our time horizon into two equal regimes

pre-pandemic: August 2013 to February 2020, and post-pandemic from March

2020 to September 2026. To answer our question we studied returns using 5

industry portfolios that represent consumer markets and the US national

economy as a whole: the retail sector (Shops), consumable products (Durbl,

NoDur), technology (HiTec), and healthcare (Hlth).

  

To compare the models before and after the pandemic we ran a multiple linear

regression on each of the industry returns and the five factors pre and post-

pandemic. To use this model successfully we must verify the assumptions of

multiple linear regression so we ran many tests. To test for normality of residuals

and correlation between residuals and the factors, we analysed the qqplots and

the residual vs fitted values regressions before covid and after covid. To help

interpret the qqplots we simulated standard normal data of the same size as our

response and plotted many qqplots to get a sense for what a typical shape looks

like, and the shape did fit within bounds. These tests suggest that the assumption

that residuals are normally distributed is reasonable.

  

We checked for autoregressive correlation between errors using the durbin-

watson test. For each model, the durbin watson test had a p-value of at least

0.11 suggesting no significant evidence of autoregressive correlation between

errors. Finally we checked for multicollinearity between the factors, since the

market risk factor and all of the factors have some linear relationship between

them by definition of the factors. We decided to compute the VIF for each

regression and compare. For each model, most VIF values were less than 2, with

all values less than 2.5. Since the VIF does not exceed 5 for any model over any

time horizon, our models do not have any significant multicollinearity problems.

  

Once we have our regressions we can compare goodness of fit within industries

via adjusted R^2 before and after the pandemic. To compare the significant

factors pre and post-pandemic we used the t-statistics and the p-value/

significance of each factor in the regression. To cross validate these findings we

also ran Lasso regression on the models before and after the pandemic in each

industry to compare feature selections. If the p-value and lasso regression

suggest a factor is significant or insignificant we interpret it as stronger evidence

for that factor's importance.

  

ChatGPT was used throughout the process for research tasks such as finding

tests to verify the assumptions of multiple linear regression, providing code

examples for implementing models in R and explaining the fama french factors.

  

# Results and Findings

  

Results of the regression are summarized in the figure below. 

![Regression Results: Fama French Five Factor model in each industry. The first model is fit on the data before covid, and the second model is fit on the data after covid.](./figures/Regression%20Output.png) 

In all industries except the tech industry and retail industry, adjusted R^2 decreased with the largest decreases

occurring in the healthcare and consumer durables industry. In the tech industry

adjusted R^2 actually increases by roughly 4 percentage points. This suggests that the

fama french model became significantly worse at fitting returns in the healthcare and

durables industry post-covid but became better at explaining returns in the tech industry.

  

In the retail industry the market risk, HML, and RMW factors were significant factors at

the 1% significance level pre and post-covid. In other words stock returns in the retail

industry are still well-fit by the fama french model post covid (adjusted R^2 about 80%)

and the factors that explain returns in this industry have not changed.

  

In the tech industry the market risk, SMB, and CMA factors were significant at the 1%

level. Post-covid, the market risk, SMB, HML, and RMW factors became significant at

less than a 0.1% level, and the RMW factor became significant at the 5% level. Lasso

regression in this industry before covid did not select the RMW factor, but kept all

factors (including the intercept post-covid). These results suggest that the RMW factor

became an economically significant factor for explaining stock returns in the tech

industry post covid.

  

The healthcare industry saw the largest drop in adjusted R^2 from 0.729 to 0.442,

suggesting that the fama french 5 factor model was significantly worse at fitting/

explaining stock returns in the healthcare industry post-covid. The market risk, HML,

RMW, and CMA factor were significant at the 1% level for explaining returns before

covid. After covid the only significant factors were CMA and market risk at the 1% level.

Lasso regression kept all of the factors pre-covid and kept the same factors post-covid.

An interpretation is that the most prevalent factor pre and post-covid for explaining

returns for healthcare firms is their investment strategies.

  

# Discussion and Conclusions

  

The fama french five factor model is surprisingly robust to structural breaks in the

market. Out of the five industries studied, three of those industries saw marginal

changes in fit as measured by adjusted R^2, with the tech industry seeing improved fit

after the pandemic. The healthcare industry and the consumer durables industries had

the largest structural change after covid. By analysing the significant factors via p-value

of coefficient estimates and lasso feature selection we were able to identify economic

relationships between returns and features after covid.

  

For future analysis, it might be beneficial to consider more frequent data, like weekly

data, over shorter time periods before, during, and after covid. Monthly data might be

too long of a time scale to isolate the effects of the pandemic on the relationship

between returns and the factors. These problems might be fixed with more granular

data.

  

We used Lasso regression to identify significant features via feature selection. However,

in every industry there was always a time horizon where lasso regression kept all of the

features including the intercept term. We suspect that this might be due to the relatively

low magnitude of the coefficients in the normal regression. For future studies we would

want to look into alternate feature selection methods including a mixture of gaussian

and lasso regression terms.

  

Finally, although we identified that the five factor model is a worse fit after covid in the

healthcare and durables industry, we did not figure out why. The fama french data

library has more granular data that splits the healthcare/durable industry portfolios into

smaller portfolios. Analyzing the five factor model in those smaller portfolios might

provide a path towards a root cause analysis for the structural break. We could also

identify other models, or other factors that could help improve the fit and still maintain

the economic interpretation of the five factor model.

  

# References

  

1. Kenneth French Data Library. French, K. R. (n.d.). *Data library*. Tuck School of

Business, Dartmouth College. Retrieved December 11, 2026, from

https://mba.tuck.dartmouth.edu/pages/faculty/ken.french/data_library.html

  

2. The Impact of COVID-19 on the Fama-French Five-Factor Model. O’Donnell, N.,

Shannon, D., Sheehan, B., & Ashraf, B. N. (2024). The impact of COVID-19 on the

Fama-French five-factor model: Unmasking industry dynamics. *International Journal of

Financial Studies, 12*(4), 98. https://doi.org/10.3390/ijfs12040098

  

3. A Five-Factor Asset Pricing Model. Fama, E. F., & French, K. R. (2015). A five-factor

asset pricing model. *Journal of Financial Economics, 116*(1), 1–22. https://doi.org/10.1016/j.jfineco.2014.10.010
