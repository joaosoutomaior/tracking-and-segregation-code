#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for the satisfaction threshold (Figure S2)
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

dat <- BehaviorSpace_load("../data/simulations/sens-satisfaction-threshold.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "T", 
                      x_label = "satisfaction threshold (T)", 
                      x_baseline = 0.74)
p

# save
ggsave("figures/fig_sens-satisfaction-threshold.png", p, width = 16, height = 10, units = "cm", dpi = 600)
