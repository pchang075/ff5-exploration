## Introduction
The Fama–French model is a multifactor asset pricing model that explains excess returns through exposures to systematic risk factors. The three-factor model was introduced by Fama and French (1993) as an extension of the traditional capital asset pricing model (CAPM) and was later expanded to include five factors (Fama & French, 2015). The full five-factor model is given by

$$ 
\begin{aligned}
R_{i,t} - R_{f,t} = \alpha_i &+ \beta_{i, \mathsf{Mkt-RF}}(R_m - R_f)_t \\
&+ \beta_{i, \mathsf{SMB}}SMB_t \\
&+ \beta_{i, \mathsf{HML}}HML_t \\
&+ \beta_{i, \mathsf{RMW}}RMW_t \\
&+ \beta_{i, \mathsf{CMA}}CMA_t + \epsilon_{i,t}.
\end{aligned}
$$

Here, $$R_{i,t}$$ is the return of industry portfolio $$i$$ in month $$t$$, $$R_{f,t}$$ is the risk-free rate, $$R_{m,t}$$ is the market portfolio return, $$\alpha_i$$ is the intercept, $$\beta_{i,j}$$ is the exposure of industry portfolio $$i$$ to factor $$j$$, and $$\epsilon_{i,t}$$ is the error term.

### Data
Our analyses used monthly factor returns from the Fama–French Five Factors (2×3) dataset and monthly value-weighted industry returns from the 10 Industry Portfolios dataset. These datasets were obtained from the Kenneth R. French Data Library (French, n.d.).

The data consist of monthly value-weighted portfolio returns constructed from eligible stocks listed on the NYSE, AMEX, and NASDAQ. Value weighting assigns each stock a weight proportional to its market capitalization relative to the total market capitalization of the portfolio. Industry portfolios are constructed by grouping stocks according to their industry classifications. For example, the healthcare industry portfolio includes companies involved in healthcare, medical equipment, and pharmaceutical manufacturing.

The five factors represent systematic sources of return variation and have specific economic interpretations. The market excess factor (Mkt-RF) measures the excess return of the overall stock market over a risk-free rate. The data uses the one-month Treasury bill rate as the risk-free rate. The size factor (SMB) measures the return spread between small-cap and large-cap stocks. The value factor (HML) measures the return spread between high book-to-market (value) stocks and low book-to-market (growth) stocks. The profitability factor (RMW) measures the return spread between companies with high operating profitability and those with low operating profitability. Finally, the investment factor (CMA) measures the return spread between companies with conservative asset growth and those investing aggressively. 

### Model Diagnostics
Prior to starting our analyses, we fit the Fama-French five-factor model to all of the available monthly return data from the technology industry and conducted several diagnostic checks to assess whether the linear regression assumptions were reasonably satisfied. We first checked for non-linearity and residual heteroskedasticity using a plot of the residuals against the fitted returns:

<figure style="text-align: center;">
  <img src="figures/residuals_vs_fitted.png"
       alt="Residuals vs fitted returns"
       style="width: 75%;">
</figure>

Since the residuals do not exhibit clear patterns with respect to the fitted returns, the plot does not suggest substantial departures from linearity or constant error variance with respect to the fitted values. Next, we checked for volatility clusters and serial correlation using a plot of the residuals against time:

<figure style="text-align: center;">
  <img src="figures/residuals_vs_time.png"
       alt="Residuals vs time"
       style="width: 75%;">
</figure>

The residuals do not exhibit obvious systematic patterns over time. However, since visual inspection alone cannot rule out serial correlation or volatility clustering. A formal diagnostic test was included in the factor exposure stability analysis. We then used a Q-Q plot to check for departures from normality:

<figure style="text-align: center;">
  <img src="figures/qq_plot.png"
       alt="Q-Q plot"
       style="width: 75%;">
</figure>

The Q-Q plot shows that the empirical residual quantiles are generally consistent with those of a theoretical normal distribution, aside from slight deviations in the tails. This suggests that the residual distribution is approximately normal. Finally, we used a correlation heatmap to check for multicollinearity:

<figure style="text-align: center;">
  <img src="figures/correlation_heatmap.png"
       alt="Correlation heatmap"
       style="width: 75%;">
</figure>

With the exception of the value and investment factors, all pairwise correlations between the factors had absolute values below 0.36. The correlation between the value and investment factors was relatively high at 0.682. To see if this poses an issue, we calculated the variance inflation factors for each factor:

<figure style="text-align: center;">
  <img src="figures/vif_table.png"
       alt="Variance inflation factor table"
       style="width: 40%;">
  <figcaption>
    Variance inflation factor table.
  </figcaption>
</figure>

Since all variance inflation factors were below the commonly used threshold of 5, problematic multicollinearity does not appear to be a concern. Because the residual-based diagnostic checks were conducted only on the technology industry model, their findings do not necessarily generalize to other industries. However, the multicollinearity diagnostics apply to models using the same explanatory variables and sample period.
