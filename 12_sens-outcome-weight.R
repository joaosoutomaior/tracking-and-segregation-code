#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for the outcome weight (Figure S5)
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

dat <- BehaviorSpace_load("../data/simulations/sens-outcome-weight.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "omega", 
                      x_label = "outcome track weight (ω)", 
                      x_baseline = 0.75)
p

# save
ggsave("figures/fig_sens-outcome-weight.png", p, width = 16, height = 10, units = "cm", dpi = 600)
