#==============================================================
# File description
#==============================================================
# contents: 
#  - general packages, colors, and ggplot theme
#  - all scripts run from the folder that contains this file
# code author: Joao Souto-Maior
# last updated: December, 2026

#==============================================================
# Packages
#==============================================================

library(tidyverse)
library(data.table)
library(cowplot)

# text in combined plots is measured with the png device
set_null_device("png")

#==============================================================
# Colors (greyscale)
#==============================================================

# regimes: no-tracking model (light) and tracking model (dark)
my2lines = c("grey55", "black")  # lines
my2points = c("white", "black")  # point fill
my2bars = c("grey80", "grey55")  # interquartile ranges
my2fills = c("grey90", "grey35")  # histograms

grayfill = "#E0E0E0"
graycolor = "grey30"

#==============================================================
# My ggplot theme
#==============================================================

ggtheme_facet = theme_minimal(base_size = 8, base_family = "sans") +
  theme(plot.background = element_rect(fill = "white", 
                                       color = "white"),
        panel.grid.minor.x = element_blank(),
        panel.grid.minor.y = element_blank(),
        panel.grid.major.x = element_line(linewidth = 0.2, 
                                          color = "gray90"),
        panel.grid.major.y = element_line(linewidth = 0.2, 
                                          color = "gray90"),
        plot.title = element_text(hjust = 0.5, 
                                  face = "bold"),
        axis.text = element_text(size = 7),
        axis.title.x = element_text(margin = margin(t = 10, r = 0, b = 0, l = 0)),
        axis.title.y = element_text(margin = margin(t = 0, r = 10, b = 0, l = 0)),
        panel.border = element_rect(colour = "black", 
                                    fill = NA, 
                                    linewidth = 0.2),
        panel.spacing.x = unit(0.9, "lines"),
        strip.text.x = element_text(size = 7.5, 
                                    color = "black", 
                                    face = "bold"),
        strip.background = element_rect(color = "black", 
                                        fill = grayfill, 
                                        linewidth = 0.4,
                                        linetype = "solid"),
        legend.position = "top",
        legend.direction = "horizontal")
