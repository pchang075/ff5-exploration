# Introduction
The Fama-French model is a linear regression model that is used to predict industry returns using market factor exposures. The model was introduced by Eugene Fama and Kenneth French in 1992 as an improvement to the traditional capital asset pricing model, initially featuring three factors before being expanded to include five factors. The full five-factor model is given by 

$$
\begin{aligned}
    R_{i,t} - R_{f,t} = \alpha_i 
    &+ \beta_{i, \mathsf{Mkt-RF}}(R_m - R_f)_t \\
    &+ \beta_{i, \mathsf{SMB}}SMB_t \\
    &+ \beta_{i, \mathsf{HML}}HML_t \\
    &+ \beta_{i, \mathsf{RMW}}RMW_t \\
    &+ \beta_{i, \mathsf{CMA}}CMA_t + \epsilon_{i,t}. \qquad \qquad (1)
\end{aligned}
$$

Here, Mkt-RF is the market excess factor,...
**Leo's discussion on each factor and the industry portfolios dataset here**

## Model Validation
Prior to starting our analyses, we fit the Fama-French five-factor model to all of the available monthly return data from the technology industry and conducted several checks to confirm that the model satisfies the linear regression assumptions. We first checked for non-linearity and residual heteroskedasticity using a plot of the residuals against the fitted returns:

[!Residuals vs fitted returns](../figures/residuals_vs_fitted.png)

<p align="center">
    <em>Figure 1. Plot of residuals against fitted returns.</em>
</p>

Since the residuals in the plot do not show any clear patterns with respect to the fitted returns, we can say that the linearity and homoskedasticity assumptions are satisfied. Next, we checked for volatility clusters and serial correlation using a plot of the residuals against time:

[!Residuals vs time](../figures/residuals_vs_time.png)

<p align="center">
    <em>Figure 2. Plot of residuals against time.</em>
</p>

Again, since the residuals in the plot do not show any clear patterns with respect to time, we can assume that volatility clustering and serial correlation are not serious issues for this model. We then used a Q-Q plot to check for departures from non-normality:

[!Q-Q plot](../figures/qq_plot.png)

<p align="center">
    <em>Figure 3. Q-Q plot.</em>
</p>

The Q-Q plot shows that the observed residuals are consistent with those from a theoretical normal distribution aside for a slight deviation at the tails. However, this slight deviation is expected, so we can conclude that there are no significant departures from normality. Finally, we used a correlation heatmap to check for multicollinearity:

[!Correlation heatmap](../figures/correlation_heatmap.png)

<p align="center">
    <em>Figure 4. Correlation heatmap.</em>
</p>

The heatmap shows that all of the factors have correlation values with magnitudes that are less than 0.36. The value and investment factors had a relatively higher correlation value of 0.682. To double check if this poses an issue, we calculated the variance infaltion factors for each factor:

[!Variance inflation table](../figures/vif_table.png)

<p align="center">
    <em>Table 1. Correlation heatmap.</em>
</p>

Since all of the variance inflation factors are below the problematic threshhold of 5, multicollinearity does not appear to be an issue for the model. However, since the checks were only done on data from technology industry, these findings are only generally applicable to the model since they do not guarantee that all of the assumptions are satisfied for every individual industry. 
