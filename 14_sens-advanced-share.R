#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for the advanced-track share (Figure S7)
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

dat <- BehaviorSpace_load("../data/simulations/sens-advanced-share.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "y", 
                      x_label = "advanced-track share (y)", 
                      x_baseline = 0.17)
p

# save
ggsave("figures/fig_sens-advanced-share.png", p, width = 16, height = 10, units = "cm", dpi = 600)
