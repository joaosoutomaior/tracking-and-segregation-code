#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for inbreeding homophily (Figure 4)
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

dat <- BehaviorSpace_load("../data/simulations/sens-homophily.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "theta", 
                      x_label = "inbreeding homophily (θ)", 
                      x_baseline = 0.4)
p

# save
ggsave("figures/fig_sens-homophily.png", p, width = 16, height = 10, units = "cm", dpi = 600)
