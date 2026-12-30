#==============================================================
# File description
#==============================================================
# contents: 
#  - stylized examples (numbers in Figure 1)
# code author: Joao Souto-Maior
# last updated: December, 2026

#==============================================================
# Set up
#==============================================================

rm(list=ls())
source("header_basic.R")

#==============================================================
# District
#==============================================================

# 1,000 students (25% Black), two schools of 500 students
# with tracking, the advanced track enrolls 25% of each school (125 students)
N_black <- 250
N_white <- 750

# each row is a classroom environment: a track, or the whole school when untracked
examples <- tribble(
  ~example,                                         ~school, ~track,     ~black, ~white,
  "1: no tracking",                                 "A",     "none",        250,    250,
  "1: no tracking",                                 "B",     "none",          0,    500,
  "2: tracking, similar achievement composition",   "A",     "advanced",      0,    125,
  "2: tracking, similar achievement composition",   "A",     "regular",     125,    250,
  "2: tracking, similar achievement composition",   "B",     "advanced",      0,    125,
  "2: tracking, similar achievement composition",   "B",     "regular",     125,    250,
  "3: tracking, achievement-based sorting",         "A",     "advanced",     38,     87,
  "3: tracking, achievement-based sorting",         "A",     "regular",       0,    375,
  "3: tracking, achievement-based sorting",         "B",     "advanced",      0,    125,
  "3: tracking, achievement-based sorting",         "B",     "regular",     212,    163)

#==============================================================
# Compute outcomes
#==============================================================

# school dissimilarity
dissimilarity <- examples %>%
  group_by(example, school) %>%
  summarise(black = sum(black),
            white = sum(white),
            .groups = "drop") %>%
  group_by(example) %>%
  summarise(school_dissimilarity = 0.5 * sum(abs(black / N_black - white / N_white)))

# average same-race share in the classroom of Black students
isolation <- examples %>%
  group_by(example) %>%
  summarise(black_classroom_isolation = sum((black / N_black) * (black / (black + white))))

# results
results <- left_join(dissimilarity, isolation, by = "example") %>%
  mutate(across(where(is.numeric), ~round(., 2)))
results

# save
write_csv(results, "output/intro-example.csv")
