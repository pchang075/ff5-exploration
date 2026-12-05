"""
This script generates simulated technology return datasets via bootstrapping and calculates the fluctuation statistics for the simulated
rolling market factor coefficients
"""

import pandas as pd
import numpy as np
import statsmodels.api as sm

from statsmodels.regression.rolling import RollingOLS

# Load data
df = pd.read_csv('data/processed/tech_returns.csv', parse_dates=['Date'], index_col='Date')

# Split data
factors = ['Mkt-RF', 'SMB', 'HML', 'RMW', 'CMA']

X = df[factors]
X = sm.add_constant(X)

y = df['HiTec']

# Fit full-sample constant-coefficient OLS model
fs_fit = sm.OLS(y, X).fit()

# Obtain full-sample fitted values and residuals
y_hat = fs_fit.fittedvalues
resid = fs_fit.resid

# Apply HC3 residual adjustment
h = fs_fit.get_influence().hat_matrix_diag
hc3_resid = resid / (1 - h)

# Perform fixed-design standard wild bootstrapping
iterations = 10000
sim_stats = np.empty((iterations, len(factors))) # NumPy array for storing simulated fluctuation statistics

rng = np.random.default_rng(51)

for b in range(iterations):
    # Generate Rademacher weights
    w = rng.choice([-1, 1], size=len(y))

    # Generate simulated residuals and returns
    sim_resid = hc3_resid * w
    y_sim = y_hat + sim_resid

    # Fit rolling OLS on simulated data
    sim_rolling_fit = RollingOLS(y_sim, X, window=60).fit(params_only=True)

    # Extract rolling coefficient estimates
    sim_rolling_betas = (sim_rolling_fit.params[factors])

    # Calculate and store fluctuation statistics
    sim_stats[b] = sim_rolling_betas.var(ddof=1)

    # Report progress
    if (b + 1) % 100 == 0:
        print(f'Completed {b + 1}/{iterations} replications')

# Convert results to DataFrame
sim_stats = pd.DataFrame(sim_stats, columns=factors)

# Save DataFrame
sim_stats.to_csv('data/processed/sim_rolling_beta_variances.csv', index=False)
print('Save simulated rolling coefficient variances to data/processed')