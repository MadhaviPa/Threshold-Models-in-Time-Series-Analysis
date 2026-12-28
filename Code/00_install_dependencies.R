# Install required packages once, if missing.
# Run this script explicitly before the analysis; requires internet access.
packages <- c("ggplot2", "tseries", "lmtest", "car", "quantmod", "rugarch")
missing_packages <- packages[!vapply(packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages) > 0) {
  install.packages(missing_packages, repos = "https://cloud.r-project.org")
}
