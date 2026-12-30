#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for the district share of Black agents (Figure S10)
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

dat <- BehaviorSpace_load("../data/simulations/sens-racial-composition.csv")

# dissimilarity: random-assignment benchmark
benchmark <- get_benchmark("../data/simulations/benchmark.csv") %>%
  filter(!grepl("isolation", outcome))

# isolation: under proportional mixing, isolation equals the share of Black agents
mixing <- expand_grid(x = unique(dat$S_b),
                      outcome = factor(outcome_labels[4:6], levels = outcome_labels))

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "S_b", 
                      x_label = "district share Black", 
                      x_baseline = 0.27) +
  geom_hline(data = benchmark, 
             aes(yintercept = benchmark),
             linetype = "dashed", 
             linewidth = 0.4, 
             color = graycolor) +
  geom_line(data = mixing, 
            aes(x = x, y = x),
            linetype = "dashed", 
            linewidth = 0.4, 
            color = graycolor)
p

# save
ggsave("figures/fig_sens-racial-composition.png", p, width = 16, height = 10, units = "cm", dpi = 600)
