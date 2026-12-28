# Tesla log returns and fGARCH/TGARCH volatility estimation
# Source: Final TM.Rmd, Madhavi Panchangum (12 January 2025).
# Original analysis preserved; package installation is in 00_install_dependencies.R.
# Requires internet access for getSymbols(); the data provider may revise observations.

# Install and load required libraries
library(quantmod)
library(rugarch)
library(tseries)
library(lmtest)

# Step 1: Fetch Real-World Data (Tesla stock prices)
getSymbols("TSLA", from = "2020-01-01", to = "2023-12-31", auto.assign = TRUE)
tsla_data <- na.omit(Cl(TSLA))  # Use closing prices
returns <- diff(log(tsla_data))[-1]  # Calculate log returns
plot(returns, main = "Log Returns of TSLA", ylab = "Returns", xlab = "Time")

# Step 2: TGARCH Model Specification and Fitting
tgarch_spec <- ugarchspec(
  variance.model = list(model = "fGARCH", garchOrder = c(1, 1), submodel = "TGARCH"),
  mean.model = list(armaOrder = c(0, 0)),  # No ARMA terms for simplicity
  distribution.model = "std"  # Student's t-distribution for returns
)
tgarch_fit <- ugarchfit(spec = tgarch_spec, data = returns)




# Step 3: Visualization
par(mfrow = c(2, 1))  # Set layout for two plots
plot(tgarch_fit, which = 3)  # Conditional variance
plot(tgarch_fit, which = 9)  # Standardized residuals
