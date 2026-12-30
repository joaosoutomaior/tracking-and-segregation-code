#==============================================================
# File description
#==============================================================
# contents: 
#  - two-way sensitivity: achievement gap by homophily (Figure S8)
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

dat <- BehaviorSpace_load("../data/simulations/sens-achievement-gap-by-homophily.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity_two_way(dat, 
                              x_var = "theta", 
                              x_label = "inbreeding homophily (θ)", 
                              x_baseline = 0.4,
                              x_breaks = c(0.2, 0.5, 0.8),
                              panel_var = "delta", 
                              panel_label = "δ", 
                              panel_baseline = -0.6)
p

# save
ggsave("figures/fig_sens-achievement-gap-by-homophily.png", p, width = 18, height = 9, units = "cm", dpi = 600)
