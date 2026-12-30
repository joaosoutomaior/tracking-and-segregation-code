#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for the Black-White achievement gap (Figure 6)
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

dat <- BehaviorSpace_load("../data/simulations/sens-achievement-gap.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "delta", 
                      x_label = "Black–White achievement gap (δ)", 
                      x_baseline = -0.6)
p

# save
ggsave("figures/fig_sens-achievement-gap.png", p, width = 16, height = 10, units = "cm", dpi = 600)
