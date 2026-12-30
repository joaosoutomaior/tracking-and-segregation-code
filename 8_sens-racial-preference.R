#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for the racial-preference weight (Figure S1)
# code author: Joao Souto-Maior
# last updated: December, 2026

#==============================================================
# Set up
#==============================================================

rm(list=ls())
source("header_basic.R")
source("header_process-ABM.R")

#==============================================================
# Load data
#==============================================================

dat <- BehaviorSpace_load("../data/simulations/sens-racial-preference.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "alpha", 
                      x_label = "race vs. distance preference (α)", 
                      x_baseline = 0.7)
p

# save
ggsave("figures/fig_sens-racial-preference.png", p, width = 16, height = 10, units = "cm", dpi = 600)
