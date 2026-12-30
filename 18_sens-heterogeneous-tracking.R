#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for tracking intensity that varies across schools (Figure S11)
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

# no-tracking model: main analysis; tracking model: advanced-track share drawn for each school
dat <- bind_rows(
  BehaviorSpace_load("../data/simulations/main.csv") %>%
    filter(regime == regime_labels[1]),
  BehaviorSpace_load("../data/simulations/sens-heterogeneous-tracking.csv"))
dat_outcomes <- get_outcomes(dat)
benchmark <- get_benchmark("../data/simulations/benchmark.csv")

#==============================================================
# Mean outcomes
#==============================================================

dat_outcomes %>%
  group_by(outcome, regime) %>%
  summarise(mean = round(mean(value), 3), 
            .groups = "drop") %>%
  pivot_wider(names_from = regime, 
              values_from = mean)

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_distribution(dat_outcomes, 
                       benchmark, 
                       labels = c("no-tracking model", "tracking model (heterogeneous y)"),
                       binwidth = 0.02) +
  theme(legend.box = "vertical", 
        legend.spacing.y = unit(0, "cm"))
p

# save
ggsave("figures/fig_sens-heterogeneous-tracking.png", p, width = 16, height = 10.5, units = "cm", dpi = 600)
