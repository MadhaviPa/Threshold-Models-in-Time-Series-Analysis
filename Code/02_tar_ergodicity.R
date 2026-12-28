# TAR cumulative time averages and initial-condition comparison
# Source: Final TM.Rmd, Madhavi Panchangum (12 January 2025).
# Original analysis preserved; package installation is in 00_install_dependencies.R.
# This chunk follows script 01 in the original document and inherits its RNG state.

# Load required libraries
library(ggplot2)

# TAR simulation function
simulate_tar <- function(initial_value, n, params, threshold) {
  x <- numeric(n)
  x[1] <- initial_value
  for (t in 2:n) {
    if (x[t-1] < threshold) {
      x[t] <- params[1] + params[2] * x[t-1] + rnorm(1, 0, 1)
    } else {
      x[t] <- params[3] + params[4] * x[t-1] + rnorm(1, 0, 1)
    }
  }
  return(x)
}

# Parameters
n <- 500
threshold <- 0
params <- c(0.5, 0.8, -0.3, 0.5)  # TAR parameters
initial_values <- c(-5, 0, 5)

# Simulate trajectories
trajectories <- lapply(initial_values, simulate_tar, n = n, params = params, threshold = threshold)

# Compute time averages
time_avg <- sapply(trajectories, function(traj) cumsum(traj) / seq_along(traj))
time_avg_df <- data.frame(Time = 1:n, Avg1 = time_avg[, 1], Avg2 = time_avg[, 2], Avg3 = time_avg[, 3])

# Generate time-average plot
time_avg_plot <- ggplot(data = time_avg_df, aes(x = Time)) +
  geom_line(aes(y = Avg1), color = "blue", alpha = 0.7) +
  geom_line(aes(y = Avg2), color = "red", alpha = 0.7) +
  geom_line(aes(y = Avg3), color = "green", alpha = 0.7) +
  labs(
    title = "Time-Averaged State Distributions",
    x = "Time",
    y = "Average Value"
  ) +
  theme_minimal()

# Print the plot
print(time_avg_plot)
