#==============================================================
# File description
#==============================================================
# contents: 
#  - two-way sensitivity: achievement gap by information (Figure 7)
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

dat <- BehaviorSpace_load("../data/simulations/sens-achievement-gap-by-information.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity_two_way(dat, 
                              x_var = "nu", 
                              x_label = "track-composition information (ν)", 
                              x_baseline = 1,
                              x_breaks = c(0, 0.5, 1),
                              panel_var = "delta", 
                              panel_label = "δ", 
                              panel_baseline = -0.6)
p

# save
ggsave("figures/fig_sens-achievement-gap-by-information.png", p, width = 18, height = 9, units = "cm", dpi = 600)
