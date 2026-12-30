#==============================================================
# File description
#==============================================================
# contents: 
#  - main result: the dual effect of tracking (Table 2 and Figure 2)
#  - termination of baseline runs (Table S2)
#  - out-of-catchment enrollment (Table S3)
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

dat <- BehaviorSpace_load("../data/simulations/main.csv")
dat_outcomes <- get_outcomes(dat)
benchmark <- get_benchmark("../data/simulations/benchmark.csv")

#==============================================================
# Mean outcomes (Table 2)
#==============================================================

results <- dat_outcomes %>%
  group_by(outcome, regime) %>%
  summarise(mean = mean(value), 
            .groups = "drop") %>%
  pivot_wider(names_from = regime, 
              values_from = mean) %>%
  mutate(difference = `tracking model` - `no-tracking model`) %>%
  left_join(benchmark, by = "outcome") %>%
  mutate(across(where(is.numeric), ~round(., 3)))
results

# share of runs in which tracking stabilizes the district (dissimilarity below 0.40)
dat %>%
  group_by(regime) %>%
  summarise(stabilized = mean(D_school < 0.40))

# save
write_csv(results, "output/main.csv")

#==============================================================
# Plot results (Figure 2)
#==============================================================

# ggplot
p <- plot_distribution(dat_outcomes, benchmark, binwidth = 0.02)
p

# save
ggsave("figures/fig_main.png", p, width = 16, height = 10, units = "cm", dpi = 600)

#==============================================================
# Termination of runs (Table S2)
#==============================================================

results <- dat %>%
  count(regime, convergence.type) %>%
  group_by(regime) %>%
  mutate(pct = round(100 * n / sum(n), 1)) %>%
  ungroup()
results

# save
write_csv(results, "output/main-termination.csv")

#==============================================================
# Out-of-catchment enrollment (Table S3)
#==============================================================

results <- dat %>%
  pivot_longer(cols = starts_with("share.out.of.catchment"),
               names_to = "group",
               values_to = "value") %>%
  mutate(group = case_when(
    group == "share.out.of.catchment" ~ "All agents",
    group == "share.out.of.catchment.black" ~ "Black agents",
    group == "share.out.of.catchment.white" ~ "White agents")) %>%
  summarize_runs(group) %>%
  mutate(across(where(is.numeric), ~round(100 * ., 2)))
results

# save
write_csv(results, "output/main-out-of-catchment.csv")
