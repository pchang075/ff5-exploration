# Introduction
The Fama-French model is a linear regression model that is used to predict industry returns using market factor exposures. The model was introduced by Eugene Fama and Kenneth French in 1992 as an improvement to the traditional capital asset pricing model, initially featuring three factors before being expanded to include five factors. The full five-factor model is given by 

$$ 
R_{i,t} - R_{f,t} = \alpha_t + \beta_{i, \mathsf{Mkt-RF}}(R_m - R_f)_t + \beta_{i, \mathsf{SMB}}SMB_t + \beta_{i, \mathsf{HML}}HML_t + \beta_{i, \mathsf{RMW}}RMW_t + \beta_{i, \mathsf{CMA}}CMA_t + \epsilon_{i,t}.
$$

The data consists of value-weighted monthly returns of different portfolios of stocks derived from stocks listed on the NYSE and NASDAQ during that month. The market refers to the market portfolio of all stocks listed on the NYSE and NASDAQ. Value weighted means that we take the market value (outstanding shares in a given month multiplied by an average monthly price) of each stock and divide it by the market value of the market portfolio. For specific industry returns the data consists of monthly returns of an industry portfolio of stocks related to that industry. For example the healthcare industry portfolio includes stocks of companies in the healthcare, medical equipment and drug manufacturing. 

The five factors are numeric summaries derived from the market portfolio that have specific economic interpretations. The market factor, RM-RF,  measures the excess return of the overall stock market over a risk-free rate. For the data in the Fama French data library the one-month treasury bill rate is used as the risk-free rate. The size factor, SMB, measures the return spread between small-cap and large-cap stocks. The value factor, HML, measures the return spread between high book-to-market (value) stocks and low book-to-market (growth) stocks. The profitability factor, RMW, measures the return spread between companies with high operating profitability and those with low operating profitability. Finally, the investment factor, CMA, measures the return spread between companies with conservative asset growth and those investing aggressively. 

## Model Validation
Prior to starting our analyses, we fit the Fama-French five-factor model to all of the available monthly return data from the technology industry and conducted several checks to confirm that the model satisfies the linear regression assumptions. We first checked for non-linearity and residual heteroskedasticity using a plot of the residuals against the fitted returns:

<figure style="text-align: center;">
  <img src="../figures/residuals_vs_fitted.png"
       alt="Residuals vs fitted returns"
       style="width: 75%;">
  <figcaption>
    Figure 1. Residuals vs. fitted returns.
  </figcaption>
</figure>

Since the residuals in the plot do not show any clear patterns with respect to the fitted returns, we can say that the linearity and homoskedasticity assumptions are satisfied. Next, we checked for volatility clusters and serial correlation using a plot of the residuals against time:

<figure style="text-align: center;">
  <img src="../figures/residuals_vs_time.png"
       alt="Residuals vs time"
       style="width: 75%;">
  <figcaption>
    Figure 2. Residuals vs. time.
  </figcaption>
</figure>

Again, since the residuals in the plot do not show any clear patterns with respect to time, we can assume that volatility clustering and serial correlation are not serious issues for this model. We then used a Q-Q plot to check for departures from non-normality:

<figure style="text-align: center;">
  <img src="../figures/qq_plot.png"
       alt="Q-Q plot"
       style="width: 75%;">
  <figcaption>
    Figure 3. Q-Q plot.
  </figcaption>
</figure>

The Q-Q plot shows that the observed residuals are consistent with those from a theoretical normal distribution aside for a slight deviation at the tails. However, this slight deviation is expected, so we can conclude that there are no significant departures from normality. Finally, we used a correlation heatmap to check for multicollinearity:

<figure style="text-align: center;">
  <img src="../figures/correlation_heatmap.png"
       alt="Correlation heatmap"
       style="width: 75%;">
  <figcaption>
    Figure 4. Correlation heatmap.
  </figcaption>
</figure>

The heatmap shows that all of the factors have correlation values with magnitudes that are less than 0.36. The value and investment factors had a relatively higher correlation value of 0.682. To double check if this poses an issue, we calculated the variance infaltion factors for each factor:

<figure style="text-align: center;">
  <img src="../figures/vif_table.png"
       alt="Variance inflation factor table"
       style="width: 75%;">
  <figcaption>
    Table 1. Variance inflation factor table.
  </figcaption>
</figure>

Since all of the variance inflation factors are below the problematic threshhold of 5, multicollinearity does not appear to be an issue for the model. However, since the checks were only done on data from technology industry, these findings are only generally applicable to the model since they do not guarantee that all of the assumptions are satisfied for every individual industry. 
