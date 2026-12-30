#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for the track contact weight (Figure S3)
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

# two experiments cover the range; in both, the outcome weight equals the contact weight
dat <- bind_rows(
  BehaviorSpace_load("../data/simulations/sens-contact-weight-low.csv"),
  BehaviorSpace_load("../data/simulations/sens-contact-weight-high.csv")) %>%
  # Equation 8 divides by lambda, which implies a very large achievement premium at low values
  filter(lambda > 0.14)

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "lambda", 
                      x_label = "track contact weight (λ)", 
                      x_baseline = 0.75)
p

# save
ggsave("figures/fig_sens-contact-weight.png", p, width = 16, height = 10, units = "cm", dpi = 600)
