#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for the achievement-composition preference ratio (Figure S4)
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

dat <- BehaviorSpace_load("../data/simulations/sens-achievement-preference.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "kappa", 
                      x_label = "achievement-composition preference ratio (κ)", 
                      x_baseline = 0.5)
p

# save
ggsave("figures/fig_sens-achievement-preference.png", p, width = 16, height = 10, units = "cm", dpi = 600)
