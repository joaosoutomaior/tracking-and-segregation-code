#==============================================================
# File description
#==============================================================
# contents: 
#  - sensitivity for the vacancy rate (Figure S6)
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

dat <- BehaviorSpace_load("../data/simulations/sens-vacancy.csv")

#==============================================================
# Plot results
#==============================================================

# ggplot
p <- plot_sensitivity(dat, 
                      x_var = "V", 
                      x_label = "vacancy rate (V)", 
                      x_baseline = 0.2)
p

# save
ggsave("figures/fig_sens-vacancy.png", p, width = 16, height = 10, units = "cm", dpi = 600)

#==============================================================
# Vacancy calibration (Figure S12)
#==============================================================

# share of agents enrolled outside their assigned school
dat_plot <- dat %>%
  rename(x = V,
         value = share.out.of.catchment) %>%
  summarize_runs(x)

# ggplot
p <- dat_plot %>%
  ggplot(aes(x = x, y = mean)) +
  # observed range among U.S. students (NCES)
  annotate("rect", 
           xmin = -Inf, xmax = Inf, 
           ymin = 0.10, ymax = 0.15,
           fill = "grey93") +
  geom_hline(yintercept = c(0.10, 0.15), 
             linetype = "dashed",
             linewidth = 0.4, 
             color = graycolor) +
  layers_sensitivity(dat_plot, 
                     baseline = data.frame(x = 0.2)) +
  scale_x_continuous("vacancy rate (V)",
                     expand = expansion(mult = 0.1)) +
  labs(y = "share enrolled outside assigned school")
p

# save
ggsave("figures/fig_vacancy-calibration.png", p, width = 16, height = 8, units = "cm", dpi = 600)
