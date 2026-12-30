#==============================================================
# File description
#==============================================================
# contents: 
#  - segregation within achievement groups (Figure 3)
# code author: Joao Souto-Maior
# last updated: December, 2026

#==============================================================
# Set up
#==============================================================

rm(list=ls())
source("header_basic.R")
source("header_process-ABM.R")

#==============================================================
# Process data
#==============================================================

# outcomes of one achievement group ("top" 20% or the "rest")
# weighted outcomes: weight of 0.75 on the track level, as in the main analysis
load_group <- function(file_path, group){
  BehaviorSpace_load(file_path) %>%
    select(regime, 
           D_school = all_of(paste0("D_school_", group)),
           D_track = all_of(paste0("D_track_", group)),
           I_b_school = all_of(paste0("I_b_school_", group)),
           I_b_track = all_of(paste0("I_b_track_", group))) %>%
    mutate(D_weighted = 0.75 * D_track + 0.25 * D_school,
           I_b_weighted = 0.75 * I_b_track + 0.25 * I_b_school) %>%
    get_outcomes()
}

# random-assignment benchmark of one achievement group
load_group_benchmark <- function(group){
  load_group("../data/simulations/main-by-achievement-benchmark.csv", group) %>%
    group_by(regime, outcome) %>%
    summarise(benchmark = mean(value), 
              .groups = "drop") %>%
    filter((regime == regime_labels[1]) == grepl("school", outcome)) %>%
    select(outcome, benchmark)
}

dat_top <- load_group("../data/simulations/main-by-achievement.csv", "top")
dat_rest <- load_group("../data/simulations/main-by-achievement.csv", "rest")

#==============================================================
# Mean outcomes
#==============================================================

results <- bind_rows("top 20%" = dat_top, 
                     "bottom 80%" = dat_rest, 
                     .id = "group") %>%
  group_by(group, outcome, regime) %>%
  summarise(mean = round(mean(value), 3), 
            .groups = "drop") %>%
  pivot_wider(names_from = regime, 
              values_from = mean)
results

# save
write_csv(results, "output/main-by-achievement.csv")

#==============================================================
# Plot results
#==============================================================

# one block of panels per achievement group
plot_group <- function(data, group, title, legend){
  plot_distribution(data, load_group_benchmark(group), bins = 30) +
    ggtitle(title) +
    theme(legend.position = legend,
          legend.box = "vertical",
          legend.box.spacing = unit(0.15, "cm"),
          legend.spacing.y = unit(0, "cm"),
          legend.key.spacing.x = unit(0.8, "cm"),
          plot.title = element_text(face = "bold", 
                                    size = 9.5, 
                                    hjust = 0))
}

# ggplot
p <- plot_grid(
  plot_group(dat_top, "top", "(a) top 20% of the achievement distribution", "top"),
  plot_group(dat_rest, "rest", "(b) bottom 80% of the achievement distribution", "none"),
  ncol = 1, 
  rel_heights = c(1.17, 1))
p

# save
ggsave("figures/fig_main-by-achievement.png", p, width = 16, height = 17.5, units = "cm", dpi = 600)
