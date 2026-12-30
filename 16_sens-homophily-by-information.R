#==============================================================
# File description
#==============================================================
# contents: 
#  - two-way sensitivity: homophily by information (Figure S9)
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

dat <- BehaviorSpace_load("../data/simulations/sens-homophily-by-information.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity_two_way(dat, 
                              x_var = "theta", 
                              x_label = "inbreeding homophily (θ)", 
                              x_baseline = 0.4,
                              x_breaks = c(0.2, 0.5, 0.8),
                              panel_var = "nu", 
                              panel_label = "ν", 
                              panel_baseline = 1)
p

# save
ggsave("figures/fig_sens-homophily-by-information.png", p, width = 18, height = 9, units = "cm", dpi = 600)
