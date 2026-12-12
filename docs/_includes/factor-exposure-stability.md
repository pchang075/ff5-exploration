## Factor Exposure Stability Analysis
The conventional constant-coefficient specification of the Fama–French five-factor model assumes that the underlying factor exposures are constant over a given estimation period. In practice, coefficient estimates obtained from different estimation windows may fluctuate even when the underlying factor exposures are constant due to estimation uncertainty. This raises the question: Are the observed fluctuations in the estimated coefficients solely due to estimation uncertainty, or do they reflect time variation in the underlying factor exposures?

Time variation in underlying factor exposures has implications for the reliability of factor models in financial applications. If exposures vary over time, full-sample coefficient estimates may not accurately represent an industry's current sensitivities to systematic risk factors, even when their standard errors are relatively small.

Eugene Fama and Kenneth French explored this question in their paper titled *Industry Costs of Equity* (Fama and French, 1997). Their study focused on the Capital Asset Pricing Model and the Fama-French three-factor model and utilized monthly returns for 48 value-weighted industry portfolios from July 1963 to December 1994. They used 60-month rolling regressions and, under the assumption that the underlying coefficients and their estimation errors were uncorrelated, decomposed the temporal variance of the rolling coefficient estimates as follows:

$$
\sigma^2(\text{Time Series}) = \sigma^2(\text{True}) + \sigma^2(\text{Estimation Error}). \qquad \qquad (1)
$$

Then, they estimated the variance of the underlying factor exposures by subtracting the average squared standard error of the rolling coefficient estimates from their observed temporal variance. Their results indicated meaningful variation in industry factor exposures after accounting for estimation uncertainty.

Our analysis investigated the same question for the five-factor model using similar methods. We incorporated simulated data into the analysis and performed hypothesis tests to assess whether the observed rolling coefficient variances are unusually large under a constant-coefficient null hypothesis. While Fama and French (1997) estimated the magnitude of underlying coefficient variability using a variance decomposition, our study constructed empirical null distributions of rolling coefficient variances to formally test coefficient constancy. The simulation-based approach also allowed us to reproduce the dependence between rolling coefficient estimates arising from overlapping estimation windows. 

### Methods
The analysis used monthly factor returns from the five-factor dataset and monthly value-weighted technology industry returns from the industry portfolios dataset. The risk-free rate was subtracted from the industry returns to obtain excess returns, which served as the response variable. To create a null distribution of coefficient variances to compare the observed rolling coefficient variances to, we employed the fixed-design wild bootstrap to generate simulated data under the constant-coefficient null hypothesis. 

We fit a full-sample linear model to all the data from July 1963 to September 2026. The coefficients from the fitted model were treated as the true underlying factor exposure values for the simulation procedure. 

We performed three tests for heteroskedasticity and serial correlation on the full-sample model. The Breusch–Pagan and Breusch–Godfrey tests did not provide statistically significant evidence of heteroskedasticity associated with the explanatory variables or serial correlation, respectively. However, the ARCH LM test provided evidence of conditional heteroskedasticity. Therefore, we used HC3-adjusted residuals and the fixed-design wild bootstrap to account for heteroskedasticity. The HC3-adjusted residuals are given by

$$
\tilde{\epsilon}_t = \frac{\hat{\epsilon}_t}{1-h_{tt}}, \qquad \qquad (2)
$$

where $$\hat{\epsilon}_t$$ is the full-sample residual for observation $$t$$ and $$h_{tt}$$ is its leverage, given by the corresponding diagonal element of the hat matrix $$H = X(X^{\mathsf{T}}X)^{-1}X^{\mathsf{T}}$$. $$X$$ is the full-sample design matrix and includes the intercept.

We generated 10,000 simulated datasets using the standard wild bootstrap, where each simulated $y_t^{*(b)}$ is given by

$$
y_t^{*(b)} = \hat{y}_t + \tilde{\epsilon}_t\omega_t^{(b)}, \qquad \qquad (3)
$$

where $\hat{y}_t$ is the full-sample fitted value, $\tilde{\epsilon}_t$ is the corresponding HC3-adjusted residual, and $\omega_t^{(b)}$ is an independently generated Rademacher weight that takes values −1 or 1 with equal probability. The observed factor returns were held fixed across all simulated datasets.

We fit rolling regression models for each of the simulated datasets to create time series of coefficients and calculated the rolling coefficient variances for each dataset. This allowed us to construct a distribution of coefficient variances under the constant-coefficient null hypothesis. A window size of 60 months was chosen to balance the precision of coefficient estimates with sensitivity to variations in factor exposures over time. Since the five-factor model features five explanatory variables and an intercept, this window size allowed for 54 residual degrees of freedom in each window. Fama and French (1997) also used this window size.

We then fit a rolling regression model to the observed data and calculated the observed rolling coefficient variances. Finally, we compared the observed coefficient variances to the distribution of simulated coefficient variances using a series of hypothesis tests. Since the simulated data were generated by treating the fitted coefficients of the full-sample model as the true, constant underlying factor exposures, any fluctuations in the simulated rolling coefficients are solely due to estimation uncertainty under the data-generating process. Thus, unusually large observed coefficient variances relative to their simulated null distributions provide evidence against the constant-coefficient null hypothesis. 

The hypothesis tests consisted of a joint test and five factor-specific tests. The main test statistic was the coefficient variance, given by 

$$
S_j = \frac{1}{T-1} \sum_{t=1}^T (\hat{\beta}_{j,t} - \bar{\hat{\beta}}_j)^2, \qquad \qquad (4)
$$

where $T$ is the number of rolling estimation windows, $\hat{\beta}_{j,t}$ is the estimated coefficient for factor $j$ in window $t$, and $\bar{\hat{\beta}}_j$ is the mean of the rolling coefficient estimates for factor $j$. The null and alternative hypotheses for the joint test were

$$
\begin{aligned}
H_0 &: \beta_{j,t} = \beta_j \quad \forall j \in \{1,\ldots,5\}, t \in \{1,...,N\}, \\
H_1 &: \exists j, t_1, t_2 \text{ such that } \beta_{j,t_1} \ne \beta_{j,t_2},
\end{aligned} \qquad \qquad (5)
$$

where $$N$$ is the number of monthly observations in the full sample. The joint test statistic used for this test was 

$$
S_{\mathsf{joint}} = \max_{j \in \{1,\ldots,5\}} Z_j, \qquad \qquad (6)
$$

where $Z_j$ is the standardized coefficient variance, given by 

$$
Z_j = \frac{S_j - \hat{\mu}_{j,0}}{\hat{\sigma}_{j,0}}. \qquad \qquad (7)
$$

Here, $$\hat{\mu}_{j,0}$$ and $$\hat{\sigma}_{j,0}$$ are the empirical mean and standard deviation of the simulated null distribution of rolling coefficient variances for factor $$j$$, respectively. The coefficient variances were standardized to account for differences in the location and dispersion of the factor-specific null distributions, allowing the statistics to be compared on a common scale. The same standardization parameters were applied to the observed and simulated coefficient variances, and the joint test statistic was calculated separately for each simulated dataset. The p-value for the test was

$$
p_{\mathrm{\mathsf{joint}}} = \frac{1 + \sum_{b=1}^B \mathbb{1}(S_{\mathsf{joint}}^{(b)} \ge S_{\mathsf{joint}}^{\mathsf{obs}})}{B+1}. \qquad \qquad (8)
$$

Here, $B$ is the number of simulated datasets, $S_{\mathsf{joint}}^{(b)}$ is the joint test statistic for the $b$th simulated dataset, $S_{\mathsf{joint}}^{\mathsf{obs}}$ is the observed joint test statistic, and $\mathbb{1}(\cdot)$ is the indicator function, which takes a value of 1 if its argument is true and 0 otherwise.

The null and alternative hypotheses of the factor-specific tests for each factor $$j \in \{1,\ldots,5\}$$ were

$$
\begin{aligned}
H_{0,j} &: \beta_{j,t} = \beta_j \forall t \in \{1,\ldots,N\}, \\
H_{1,j} &: \exists t_1,t_2 \in \{1,...,N\} \text{ such that } \beta_{j,t_1} \ne \beta_{j,t_2},
\end{aligned} \qquad \qquad (9)
$$

The factor-specific test statistic was the standardized coefficient variance $Z_j$, given by Equation 7. We used the single-step max-T adjustment to account for multiple testing. Each observed standardized coefficient variance was compared against the empirical null distribution of the joint test statistic rather than its respective factor-specific null distribution. The adjusted p-value was therefore given by

$$
p_{j,\mathsf{adj}} = \frac{1 + \sum_{b=1}^B \mathbb{1}(S_{\mathsf{joint}}^{(b)} \ge Z_j^{\mathsf{obs}})}{B+1}, \qquad \qquad (10)
$$

where $Z_j^{\mathsf{obs}}$ is the observed standardized coefficient variance for factor $j$. The other elements of Equation 10 are defined in the same way as those in Equation 8. We used a significance level of 0.05 for all of the hypothesis tests.

### Results and Discussion
The joint test yielded a p-value of 0.0003, leading to rejection of the joint null hypothesis at the 0.05 significance level. This provides evidence against the hypothesis that all five underlying factor exposures remained constant throughout the sample period. Below are the results for the factor-specific hypothesis tests:

<figure style="text-align: center;">
  <img src="figures/hypothesis_test_results.png"
       alt="Hypothesis test results"
       style="width: 110%; max-width: none; position: relative; left: 50%; transform: translateX(-50%); display: block;">
  <figcaption>
    Hypothesis test results.
  </figcaption>
</figure>

<figure style="text-align: center;">
  <img src="figures/null_distribution.png"
       alt="Null distribution of the joint test statistic"
       style="width: 90%;">
</figure>

Under the simulation-based testing procedure, the tests for the value (HML) and investment (CMA) factors were statistically significant even at a significance level of 0.01, providing strong evidence against the constant-coefficient null hypothesis for those factors. Although the test for the profitability factor (RMW) yielded a relatively small p-value of 0.0643, it did not reach statistical significance at the 0.05 significance level. The tests for the market excess (Mkt-RF) and size (SMB) factors also provided insufficient evidence to reject their respective null hypotheses. However, failure to reject these hypotheses does not establish that the underlying exposures are constant.

Although the investment factor exhibited the largest observed rolling coefficient variance, the value factor exhibited the largest standardized test statistic. This highlights the importance of accounting for differences in estimation uncertainty across factors when assessing the stability of underlying factor exposures.

Our results are qualitatively consistent with Fama and French (1997). They observed time variation in industry-level factor exposures but found that the extent of the underlying variability differed across factors and industries. In particular, their estimates of underlying coefficient variability, averaged across industries, were greatest for the value exposure, followed by the size and market exposures. Similarly, our study found statistically significant evidence of time variation in the value exposure but insufficient evidence of time variation in the market and size exposures. By extending the analysis to the five-factor model, our study also found strong evidence against the constant-coefficient null hypothesis for the investment exposure, while the evidence against the null hypothesis for the profitability exposure did not reach statistical significance at the 0.05 level. 

Direct comparisons between the two studies are limited by differences in model specifications, industry classifications, sample periods, and statistical methodologies. Nevertheless, the findings of both studies suggest that the appropriateness of the constant-coefficient specification may differ across factor exposures. Because of this, full-sample coefficient estimates may not adequately represent an industry's factor exposures at a given point in time. Furthermore, while Fama and French estimated the magnitude of underlying coefficient variability, the standardized test statistics in our study quantify how unusual the observed coefficient variances are under the constant-coefficient null hypothesis.

### Limitations and Future Work
This analysis has five main limitations. First, the analysis was restricted to the technology industry, limiting the generalizability of the results to other industries. Second, only a single rolling window size was considered, so the sensitivity of the results to the choice of window size was not evaluated. Third, the HC3 residual adjustment and standard wild bootstrap do not explicitly account for serial dependence or reproduce conditional variance dynamics. Although the Breusch–Godfrey test did not provide statistically significant evidence of serial correlation, this does not establish its absence. Additionally, the simulated distribution was constructed under the joint null hypothesis, and the validity of factor-specific inference under partial alternatives was not established. Finally, the methodology assesses evidence against coefficient constancy but does not estimate the magnitude or characterize the temporal dynamics of underlying factor exposures. Future work could address these limitations by extending the analysis to additional industries, evaluating sensitivity to different rolling window sizes, incorporating serial dependence-robust simulation methods, and employing time-varying coefficient models to characterize the underlying factor exposure dynamics. Future work could also investigate testing procedures that provide valid factor-specific inference when other factor exposures are time-varying.
