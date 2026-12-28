# AirPassengers AR(1) and statistical diagnostics
# Source: Final TM.Rmd, Madhavi Panchangum (12 January 2025).
# Original analysis preserved; package installation is in 00_install_dependencies.R.

# Load necessary libraries


library(tseries)
library(lmtest)
library(car)

# Load and transform the data
data("AirPassengers")
real_data <- log(AirPassengers)  # Log-transformed data

# ADF Test for Stationarity
adf_result <- adf.test(real_data)
cat("ADF Test Statistic:", adf_result$statistic, "\n")
cat("ADF p-value:", adf_result$p.value, "\n")

# Fit AR(1) model
linear_model <- arima(real_data, order = c(1, 0, 0))


# RESET Test for Linearity
reset_test <- resettest(linear_model$residuals ~ time(real_data), power = 2:3, type = "fitted")
cat("RESET Test Statistic:", reset_test$statistic, "\n")
cat("RESET p-value:", reset_test$p.value, "\n")

# Ljung-Box Test for Residual Autocorrelation
box_test <- Box.test(linear_model$residuals, lag = 10, type = "Ljung-Box")
cat("Ljung-Box Test Statistic:", box_test$statistic, "\n")
cat("Ljung-Box p-value:", box_test$p.value, "\n")
