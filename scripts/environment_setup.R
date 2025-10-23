###############################################
# 📦 STANDARDIZED ENVIRONMENT SETUP
# Project: PureSip Beverages – Sentiment & Sales Analysis
# Framework: Google Data Analytics APAPASA
# Author: Evans Gichunji
# Purpose: Define a reproducible environment across all R Markdown files
# Date: 2025-10-22
###############################################

# -------------------------------
# 1️⃣ Load Required Libraries
# -------------------------------
required_packages <- c(
  "tidyverse",    # Core data manipulation and visualization
  "here",         # Reproducible project-root referencing
  "janitor",      # Data cleaning utilities
  "lubridate",    # Date/time manipulation
  "tidytext",     # Text mining and sentiment analysis
  "stringr",      # String manipulation
  "skimr",        # Quick data summaries
  "readr",        # Fast and consistent data reading
  "ggplot2",      # Data visualization
  "forcats",      # Factor manipulation
  "knitr",        # Report generation tools
  "broom",        # Model output tidying
  "corrr",        # Correlation analysis
  "scales"        # Number formatting for visualizations
)

# Install missing packages automatically
missing_pkgs <- required_packages[!(required_packages %in% installed.packages()[, "Package"])]
if (length(missing_pkgs)) install.packages(missing_pkgs, dependencies = TRUE)

# Load all packages
invisible(lapply(required_packages, library, character.only = TRUE))

# -------------------------------
# 2️⃣ Define Reproducible Root Path
# -------------------------------
# 'here::here()' automatically sets the root to the project folder containing the .Rproj file
root <- here::here()

# -------------------------------
# 3️⃣ Define Standardized Directory Paths
# -------------------------------
path_data_raw      <- file.path(root, "03_Prepare", "data", "raw")
path_data_clean    <- file.path(root, "03_Prepare", "data", "clean")
path_scripts       <- file.path(root, "04_Analyze", "scripts")
path_outputs       <- file.path(root, "outputs")
path_figures       <- file.path(path_outputs, "figures")
path_models        <- file.path(path_outputs, "models")
path_reports       <- file.path(path_outputs, "reports")
path_tableau       <- file.path(root, "05_Share", "05_Share_Tableau_Dashboard")

# -------------------------------
# 4️⃣ knitr Options for R Markdown
# -------------------------------
knitr::opts_chunk$set(
  echo = TRUE,
  warning = FALSE,
  message = FALSE,
  fig.path = paste0(path_figures, "/"),
  fig.width = 7,
  fig.height = 5,
  fig.align = "center"
)

# -------------------------------
# 5️⃣ Optional Global Settings
# -------------------------------
theme_set(theme_minimal(base_size = 13))
options(scipen = 999)   # Avoid scientific notation in plots
options(dplyr.summarise.inform = FALSE)  # Suppress summarise info messages

# -------------------------------
# 6️⃣ Source Custom Functions (if available)
# -------------------------------
# Example:
# source(file.path(path_scripts, "custom_functions.R"))

# -------------------------------
# 7️⃣ Confirm Environment Setup
# -------------------------------
message("✅ Environment setup complete. Project root: ", root)
message("📂 Data (raw): ", path_data_raw)
message("📂 Data (clean): ", path_data_clean)
message("📂 Outputs: ", path_outputs)
message("📊 Figures saved to: ", path_figures)
