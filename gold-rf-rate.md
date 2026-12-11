Gold Risk-Free Rate Analysis

# Problem and Motivation:
One of the basic assumptions of the Fama-French Model is having Treasury bills serve as the risk-free rate. The rate of return of Treasury bills is determined in advance by the government which makes it predictable and stable. However, prior to the U.S. going off the gold standard in 1971, gold was the universal measure for the value of a currency. Gold's problem though is it's volatility (financially). We wanted to see if in spite of its volatility, gold would still serve as a good alternative risk-free rate. In our world where central banks are diversifying away from the dollar, this substitution of gold for Treasury bills tests whether gold could serve as a standard it once was.

# Methodology:
ChatGPT was crucial in writing the R code to implement the analysis. Starting with CAPM, then moving on to FF3 and finally to FF5, ChatGPT was used to write the code to read the data and create the models based on the data. In the gold comparison, ChatGPT merged the gold data with the original datasets in order to create the models for gold and compare them to the original FF5 models. Another area in which AI helped was explaining the problems associated with using gold as the risk free rate and the importance of $\text{Var}(G)$ in the equation below: $$\text{Cov}(S-G,M-G)=\text{Cov}(S,M)-\text{Cov}(S,G)-\text{Cov}(M,G)+\text{Var}(G)$$

# Results and Findings:
The TBill and Gold regression models for each of the 10 industries are below. Note that for the TBill model, the dependent variable is $Y_{\text{TBill}} = R_i - R_f$ whereas for gold, it is $Y_{\text{Gold}} = R_i - R_g$. Consequently, the R-squared values for the models cannot be directly interpreted as evidence that gold produces more accurate predictions of actual industry returns.

The original Fama–French Five-Factor (FF5) model using U.S. Treasury bills as the risk-free benchmark is:
$$\boxed{ R_i-R_f =\alpha_i+\beta_M(R_m-R_f) +\beta_S SMB+\beta_H HML+\beta_R RMW+\beta_C CMA+\varepsilon_i }$$

Compare that with the gold FF5 model:
$$\boxed{ R_i-R_g=\alpha_{(g)}+\beta_{M(g)}(R_m-R_g)+\beta_{S(g)} SMB+\beta_{H(g)} HML+\beta_{R(g)} RMW+\beta_{C(g)} CMA+\varepsilon }$$

| Industry | Benchmark | Intercept | Market | SMB | HML | RMW | CMA | R² | Adj. R² |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|
| NoDur | TBill | -0.0458 | 0.6853 | -0.0337 | 0.0405 | 0.3696 | 0.3712 | 0.6533 | 0.6476 |
| NoDur | Gold | -0.3061 | 0.8027 | -0.0472 | 0.0348 | 0.4402 | 0.4093 | 0.8168 | 0.8138 |
| Durbl | TBill | -0.1369 | 1.5199 | 0.5381 | 0.0452 | 0.5449 | -0.3379 | 0.5666 | 0.5595 |
| Durbl | Gold | 0.2945 | 1.2812 | 0.5691 | 0.0774 | 0.4101 | -0.4382 | 0.6172 | 0.6110 |
| Manuf | TBill | -0.1830 | 1.0859 | 0.1624 | 0.1159 | 0.3646 | 0.1493 | 0.8912 | 0.8895 |
| Manuf | Gold | -0.1113 | 1.0315 | 0.1704 | 0.1288 | 0.3362 | 0.1202 | 0.9300 | 0.9288 |
| Enrgy | TBill | -0.1489 | 0.9769 | 0.1978 | 0.5900 | 0.2589 | 0.1705 | 0.4917 | 0.4834 |
| Enrgy | Gold | -0.1674 | 0.9651 | 0.2008 | 0.5999 | 0.2559 | 0.1563 | 0.6159 | 0.6096 |
| HiTec | TBill | 0.3116 | 1.2062 | -0.0930 | -0.4251 | -0.4162 | -0.1527 | 0.8940 | 0.8923 |
| HiTec | Gold | 0.4822 | 1.1262 | -0.0836 | -0.4198 | -0.4637 | -0.1803 | 0.9167 | 0.9153 |
| Telcm | TBill | -0.3778 | 0.9619 | -0.2270 | 0.0396 | -0.1504 | 0.2628 | 0.6409 | 0.6350 |
| Telcm | Gold | -0.4099 | 0.9977 | -0.2328 | 0.0279 | -0.1332 | 0.2854 | 0.7719 | 0.7682 |
| Shops | TBill | 0.0290 | 0.9420 | 0.0616 | -0.0722 | 0.3724 | -0.0226 | 0.7698 | 0.7660 |
| Shops | Gold | -0.0197 | 0.9901 | 0.0540 | -0.0867 | 0.3961 | 0.0066 | 0.8704 | 0.8683 |
| Hlth | TBill | 0.1681 | 0.6875 | -0.0764 | -0.1513 | 0.0177 | 0.3698 | 0.5085 | 0.5004 |
| Hlth | Gold | -0.0908 | 0.8184 | -0.0926 | -0.1642 | 0.0937 | 0.4196 | 0.7103 | 0.7056 |
| Utils | TBill | 0.1622 | 0.5952 | -0.1055 | 0.0242 | 0.2491 | 0.4327 | 0.3633 | 0.3529 |
| Utils | Gold | -0.1730 | 0.7566 | -0.1248 | 0.0115 | 0.3442 | 0.4904 | 0.6143 | 0.6080 |
| Other | TBill | -0.1019 | 1.0452 | -0.0520 | 0.6100 | -0.0253 | -0.1918 | 0.9214 | 0.9202 |
| Other | Gold | -0.0652 | 1.0512 | -0.0545 | 0.5992 | -0.0263 | -0.1782 | 0.9540 | 0.9532 |

To evaluate the two benchmarks on a common outcome, we reconstruct raw industry returns by adding the corresponding benchmark return back to each model's fitted values. We then compare both models using common-target R-squared and out-of-sample RMSE. The reported $R^2$ values are calculated against raw industry returns.

| Industry | Benchmark | Estimated Regression Equation                                                             |     R² | Adj. R² |
| -------- | --------- | ----------------------------------------------------------------------------------------- | -----: | ------: |
| NoDur    | TBill     | $Y=-0.0458+1.0000(R_f)+0.6853(Mkt-RF)-0.0337(SMB)+0.0405(HML)+0.3696(RMW)+0.3712(CMA)$    | 0.6511 |  0.6454 |
| NoDur    | Gold      | $Y=-0.3061+1.0000(Gold)+0.8027(Mkt-Gold)-0.0472(SMB)+0.0348(HML)+0.4402(RMW)+0.4093(CMA)$ | 0.6197 |  0.6134 |
| Durbl    | TBill     | $Y=-0.1369+1.0000(R_f)+1.5199(Mkt-RF)+0.5381(SMB)+0.0452(HML)+0.5449(RMW)-0.3379(CMA)$    | 0.5657 |  0.5586 |
| Durbl    | Gold      | $Y=+0.2945+1.0000(Gold)+1.2812(Mkt-Gold)+0.5691(SMB)+0.0774(HML)+0.4101(RMW)-0.4382(CMA)$ | 0.5438 |  0.5363 |
| Manuf    | TBill     | $Y=-0.1830+1.0000(R_f)+1.0859(Mkt-RF)+0.1624(SMB)+0.1159(HML)+0.3646(RMW)+0.1493(CMA)$    | 0.8909 |  0.8891 |
| Manuf    | Gold      | $Y=-0.1113+1.0000(Gold)+1.0315(Mkt-Gold)+0.1704(SMB)+0.1288(HML)+0.3362(RMW)+0.1202(CMA)$ | 0.8873 |  0.8855 |
| Enrgy    | TBill     | $Y=-0.1489+1.0000(R_f)+0.9769(Mkt-RF)+0.1978(SMB)+0.5900(HML)+0.2589(RMW)+0.1705(CMA)$    | 0.4909 |  0.4826 |
| Enrgy    | Gold      | $Y=-0.1674+1.0000(Gold)+0.9651(Mkt-Gold)+0.2008(SMB)+0.5999(HML)+0.2559(RMW)+0.1563(CMA)$ | 0.4915 |  0.4832 |
| HiTec    | TBill     | $Y=+0.3116+1.0000(R_f)+1.2062(Mkt-RF)-0.0930(SMB)-0.4251(HML)-0.4162(RMW)-0.1527(CMA)$    | 0.8936 |  0.8919 |
| HiTec    | Gold      | $Y=+0.4822+1.0000(Gold)+1.1262(Mkt-Gold)-0.0836(SMB)-0.4198(HML)-0.4637(RMW)-0.1803(CMA)$ | 0.8892 |  0.8873 |
| Telcm    | TBill     | $Y=-0.3778+1.0000(R_f)+0.9619(Mkt-RF)-0.2270(SMB)+0.0396(HML)-0.1504(RMW)+0.2628(CMA)$    | 0.6387 |  0.6328 |
| Telcm    | Gold      | $Y=-0.4099+1.0000(Gold)+0.9977(Mkt-Gold)-0.2328(SMB)+0.0279(HML)-0.1332(RMW)+0.2854(CMA)$ | 0.6378 |  0.6319 |
| Shops    | TBill     | $Y=+0.0290+1.0000(R_f)+0.9420(Mkt-RF)+0.0616(SMB)-0.0722(HML)+0.3724(RMW)-0.0226(CMA)$    | 0.7686 |  0.7648 |
| Shops    | Gold      | $Y=-0.0197+1.0000(Gold)+0.9901(Mkt-Gold)+0.0540(SMB)-0.0867(HML)+0.3961(RMW)+0.0066(CMA)$ | 0.7662 |  0.7623 |
| Hlth     | TBill     | $Y=+0.1681+1.0000(R_f)+0.6875(Mkt-RF)-0.0764(SMB)-0.1513(HML)+0.0177(RMW)+0.3698(CMA)$    | 0.5061 |  0.4981 |
| Hlth     | Gold      | $Y=-0.0908+1.0000(Gold)+0.8184(Mkt-Gold)-0.0926(SMB)-0.1642(HML)+0.0937(RMW)+0.4196(CMA)$ | 0.4722 |  0.4635 |
| Utils    | TBill     | $Y=+0.1622+1.0000(R_f)+0.5952(Mkt-RF)-0.1055(SMB)+0.0242(HML)+0.2491(RMW)+0.4327(CMA)$    | 0.3649 |  0.3545 |
| Utils    | Gold      | $Y=-0.1730+1.0000(Gold)+0.7566(Mkt-Gold)-0.1248(SMB)+0.0115(HML)+0.3442(RMW)+0.4904(CMA)$ | 0.3178 |  0.3066 |
| Other    | TBill     | $Y=-0.1019+1.0000(R_f)+1.0452(Mkt-RF)-0.0520(SMB)+0.6100(HML)-0.0253(RMW)-0.1918(CMA)$    | 0.9213 |  0.9200 |
| Other    | Gold      | $Y=-0.0652+1.0000(Gold)+1.0512(Mkt-Gold)-0.0545(SMB)+0.5992(HML)-0.0263(RMW)-0.1782(CMA)$ | 0.9230 |  0.9218 |

Notice that TBills have a higher common-target in-sample $R^2$ in 8 of 10 industries. Gold performs slightly better in Energy and Other. These results contrast sharply with the original benchmark-relative $R^2$ comparisons where gold had the higher $R^2$ (albeit for a different dependent variable) because both models are now evaluated against the same raw industry returns.

# Discussion and Conclusions:
In a nutshell, gold is not a good alternative risk-free asset. The main problem is the variance of gold. Even if the original industry and market returns were uncorrelated, subtracting the same volatile gold return from both could make the resulting variables strongly correlated. $$\begin{aligned}\operatorname{Cov}(R_i-R_G,R_M-R_G) =\operatorname{Cov}(R_S,R_M)-\operatorname{Cov}(R_S,R_G)-\operatorname{Cov}(R_M,R_G)+\boxed{\operatorname{Var}(R_G)} \end{aligned} $$ And even if we change the $Y$ to just be raw industry returns, gold does not outperform TBills (though the $R^2$ values are remarkably close). Possible directions for future work is to expand the dataset to include data before 2000s, possibly going back to 1900s and see if gold serves as a better metric than TBills in the high noon era of the Gold Standard prior to its sunset in the 1970s.

# References:
Abdullah, M., Abdou, H. A., Godfrey, C., Elamer, A. A., & Ahmed, Y. (2023). Assessing the use of gold as a zero-beta asset in empirical asset pricing: Application to the US equity market. _Journal of Risk and Financial Management, 16_(3), Article 204. [https://doi.org/10.3390/jrfm16030204](https://doi.org/10.3390/jrfm16030204?utm_source=chatgpt.com)
