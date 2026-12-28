# Linear AR and threshold AR simulation
# Source: Final TM.Rmd, Madhavi Panchangum (12 January 2025).
# Original analysis preserved; package installation is in 00_install_dependencies.R.

simulate_tar_process <- function(n, threshold = 1, phi1 = 0.6, phi2 = 0.4, sigma = 1) {
  # Initialize time series
  x <- numeric(n)
  noise <- rnorm(n, mean = 0, sd = sigma) # Generate Gaussian noise
  
  # Generate the TAR process
  for (t in 2:n) {
    if (x[t-1] <= threshold) {
      x[t] <- phi1 * x[t-1] + noise[t]
    } else {
      x[t] <- phi2 * x[t-1] + noise[t]
    }
  }
  return(x)
}

simulate_linear_ar <- function(n, phi = 0.5, sigma = 1) {
  # Initialize time series
  x <- numeric(n)
  noise <- rnorm(n, mean = 0, sd = sigma) # Generate Gaussian noise
  
  # Generate the Linear AR process
  for (t in 2:n) {
    x[t] <- phi * x[t-1] + noise[t]
  }
  return(x)
}

# Set parameters
n <- 1000           # Number of time points
threshold <- 1       # Threshold value
phi1 <- 0.6          # Coefficient for regime 1
phi2 <- 0.4          # Coefficient for regime 2
phi <- 0.5           # Coefficient for Linear AR process
sigma <- 1           # Standard deviation of noise

# Simulate the TAR and Linear AR processes
set.seed(123)        # For reproducibility
tar_series <- simulate_tar_process(n, threshold, phi1, phi2, sigma)
linear_ar_series <- simulate_linear_ar(n, phi, sigma)


# Check and print basic statistics
mean_tar <- mean(tar_series)
var_tar <- var(tar_series)
mean_linear_ar <- mean(linear_ar_series)
var_linear_ar <- var(linear_ar_series)

cat("TAR Process - Mean of X(t):", mean_tar, "Variance of X(t):", var_tar, "\n")
cat("Linear AR Process - Mean of X(t):", mean_linear_ar, "Variance of X(t):", var_linear_ar, "\n")
# Plot the histogram of the TAR process
hist(tar_series, breaks = 30, col = "lightblue", border = "black",
     main = "Histogram with Linear AR and Threshold AR Curves",
     xlab = "X(t)", ylab = "Frequency", probability = TRUE) # Set probability = TRUE for density

# Density for TAR process
tar_density <- density(tar_series)

# Density for Linear AR process
linear_ar_density <- density(linear_ar_series)


# Add density curves to the histogram
lines(tar_density, col = "blue", lwd = 2, lty = 1)             # TAR Process
lines(linear_ar_density, col = "red", lwd = 2, lty = 1)        # Linear AR Process

# Add legend
legend("topright", legend = c("TAR Process", "Linear AR Process"),
       col = c("blue", "red"), lwd = 2, lty = c(1, 1))
