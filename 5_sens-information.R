#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for information about track composition (Figure 5)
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

dat <- BehaviorSpace_load("../data/simulations/sens-information.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "nu", 
                      x_label = "track-composition information (ν)", 
                      x_baseline = 1)
p

# save
ggsave("figures/fig_sens-information.png", p, width = 16, height = 10, units = "cm", dpi = 600)

#==============================================================
# Share of stabilized runs
#==============================================================

# runs that end with school dissimilarity below 0.40
dat %>%
  filter(nu %in% c(0, 1)) %>%
  group_by(regime, nu) %>%
  summarise(stabilized = round(mean(D_school < 0.40), 2),
            .groups = "drop")
