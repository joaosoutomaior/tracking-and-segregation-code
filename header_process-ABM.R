#==============================================================
# File description
#==============================================================
# contents: 
#  - functions to process and plot output from Netlogo's behaviorspace
# code author: Joao Souto-Maior
# last updated: December, 2026

#==============================================================
# Labels
#==============================================================

regime_labels = c("no-tracking model", "tracking model")

outcome_vars = c("D_school", "D_track", "D_weighted",
                 "I_b_school", "I_b_track", "I_b_weighted")

outcome_labels = c("dissimilarity (school)", "dissimilarity (track)",
                   "dissimilarity (weighted)", "isolation (school)",
                   "isolation (track)", "isolation (weighted)")

#==============================================================
# Process data
#==============================================================

# load a table produced by behaviorspace
BehaviorSpace_load <- function(file_path){
  data <- as_tibble(read.csv(file_path, 
                             skip = 6, 
                             header = TRUE)) %>%
    mutate(regime = ifelse(beta == "no-tracking", regime_labels[1], regime_labels[2]),
           regime = factor(regime, levels = regime_labels))
  data
}

# from one row per run to one row per run and outcome
get_outcomes <- function(data, vars = outcome_vars){
  data %>%
    pivot_longer(cols = all_of(vars),
                 names_to = "outcome",
                 values_to = "value") %>%
    mutate(outcome = factor(outcome, 
                            levels = vars, 
                            labels = outcome_labels)) %>%
    filter(!is.na(value))
}

# mean and interquartile range across runs
summarize_runs <- function(data, ...){
  data %>%
    group_by(regime, ...) %>%
    summarise(mean = mean(value),
              p25 = quantile(value, 0.25),
              p75 = quantile(value, 0.75),
              .groups = "drop")
}

# random-assignment benchmark (T = 0, so that nobody moves)
# school-level outcomes: no-tracking regime; track-level and weighted outcomes: tracking regime
get_benchmark <- function(file_path, vars = outcome_vars){
  BehaviorSpace_load(file_path) %>%
    get_outcomes(vars) %>%
    group_by(regime, outcome) %>%
    summarise(benchmark = mean(value), 
              .groups = "drop") %>%
    filter((regime == regime_labels[1]) == grepl("school", outcome)) %>%
    select(outcome, benchmark)
}

#==============================================================
# Plot results of sensitivity analyses
#==============================================================

# layers shared by all sensitivity plots
# dat_plot: output of summarize_runs; baseline: data frame with the calibrated value of the parameter
layers_sensitivity <- function(dat_plot, baseline, point_size = 1.3){
  list(
    geom_vline(data = baseline,
               aes(xintercept = x, 
                   linetype = "calibrated baseline"),
               linewidth = 0.35, 
               color = "black", 
               key_glyph = "path"),
    geom_linerange(data = dat_plot %>% filter(regime == regime_labels[1]),
                   aes(ymin = p25, ymax = p75), 
                   color = my2bars[1],
                   linewidth = 1.3),
    geom_linerange(data = dat_plot %>% filter(regime == regime_labels[2]),
                   aes(ymin = p25, ymax = p75), 
                   color = my2bars[2],
                   linewidth = 0.55),
    geom_line(aes(color = regime), 
              linewidth = 0.5),
    geom_point(aes(color = regime, 
                   fill = regime), 
               shape = 21,
               size = point_size, 
               stroke = 0.45),
    scale_color_manual(values = my2lines),
    scale_fill_manual(values = my2points),
    scale_linetype_manual(values = "dotted"),
    guides(color = guide_legend(order = 1), 
           fill = guide_legend(order = 1),
           linetype = guide_legend(order = 2)),
    labs(y = NULL, color = NULL, fill = NULL, linetype = NULL),
    ggtheme_facet)
}

# one parameter, six outcomes
plot_sensitivity <- function(data, x_var, x_label, x_baseline){
  dat_plot <- data %>%
    get_outcomes() %>%
    rename(x = all_of(x_var)) %>%
    summarize_runs(outcome, x)
  
  dat_plot %>%
    ggplot(aes(x = x, y = mean)) +
    layers_sensitivity(dat_plot, 
                       baseline = data.frame(x = x_baseline)) +
    facet_wrap(~outcome, nrow = 2) +
    scale_x_continuous(x_label,
                       breaks = pretty(unique(dat_plot$x), 4),
                       expand = expansion(mult = 0.1))
}

# two parameters, two outcomes (school dissimilarity and weighted isolation)
plot_sensitivity_two_way <- function(data, 
                                     x_var, x_label, x_baseline, x_breaks,
                                     panel_var, panel_label, panel_baseline){
  dat_plot <- data %>%
    get_outcomes() %>%
    filter(outcome %in% c("dissimilarity (school)", "isolation (weighted)")) %>%
    rename(x = all_of(x_var),
           panel_value = all_of(panel_var)) %>%
    summarize_runs(outcome, x, panel_value) %>%
    mutate(panel = paste0(panel_label, " = ", gsub("-", "\u2212", as.character(panel_value))),
           panel = fct_reorder(panel, panel_value))
  
  # the calibrated baseline appears only in the panel with the baseline value
  baseline <- dat_plot %>%
    filter(abs(panel_value - panel_baseline) < 1e-9) %>%
    dplyr::distinct(panel) %>%
    mutate(x = x_baseline)
  
  dat_plot %>%
    ggplot(aes(x = x, y = mean)) +
    layers_sensitivity(dat_plot, baseline, point_size = 1) +
    facet_grid(outcome ~ panel, scales = "free_y") +
    scale_x_continuous(x_label,
                       breaks = x_breaks,
                       labels = function(b) formatC(b, format = "g"))
}

#==============================================================
# Plot distribution of outcomes across runs
#==============================================================

# data: output of get_outcomes; benchmark: output of get_benchmark
plot_distribution <- function(data, benchmark, labels = regime_labels, ...){
  
  # compute means
  mu <- data %>%
    group_by(regime, outcome) %>%
    summarise(group_mean = mean(value), 
              .groups = "drop")
  
  ggplot(data, aes(x = value, fill = regime)) +
    geom_histogram(data = data %>% filter(regime == regime_labels[2]),
                   position = "identity", 
                   color = "white", 
                   linewidth = 0.15,
                   ...) +
    # empty bins are dropped, so that no line is drawn at zero
    geom_histogram(data = data %>% filter(regime == regime_labels[1]),
                   aes(y = after_stat(ifelse(count > 0, count, NA))),
                   position = "identity", 
                   alpha = 0.55, 
                   color = graycolor,
                   linewidth = 0.2, 
                   na.rm = TRUE,
                   ...) +
    geom_vline(data = mu,
               aes(xintercept = group_mean, 
                   color = regime,
                   linetype = "mean of model runs"),
               linewidth = 0.5, 
               key_glyph = "path") +
    geom_vline(data = benchmark,
               aes(xintercept = benchmark,
                   linetype = "random-assignment benchmark"),
               linewidth = 0.5, 
               color = "black", 
               key_glyph = "path") +
    facet_wrap(~outcome, scales = "free_x", nrow = 2) +
    scale_fill_manual(values = my2fills, 
                      breaks = regime_labels, 
                      labels = labels) +
    scale_color_manual(values = my2lines, 
                       guide = "none") +
    scale_linetype_manual(values = c("mean of model runs" = "dashed",
                                     "random-assignment benchmark" = "dotted")) +
    guides(fill = guide_legend(order = 1), 
           linetype = guide_legend(order = 2)) +
    labs(x = "equilibrium value", 
         y = "number of runs", 
         fill = NULL,
         linetype = NULL) +
    ggtheme_facet +
    theme(legend.key.size = unit(0.4, "cm"),
          legend.key.width = unit(0.6, "cm"),
          legend.text = element_text(size = 6.5))
}
