#==============================================================
# File description
#==============================================================
# contents: 
#  - sample of Black-White districts from the CRDC and the CCD (2021-22)
#  - district values used in the baseline parameterization (Table 1)
# code author: Joao Souto-Maior
# last updated: December, 2026

#==============================================================
# Set up
#==============================================================

rm(list=ls())
source("header_basic.R")

#==============================================================
# Load CRDC data
#==============================================================

# enrollment
file = "../data/CRDC_2021-22/SCH/Enrollment.csv"
df_enr <- fread(file, select = c("COMBOKEY", "LEAID", "SCHID", "JJ"))

# school characteristics
file = "../data/CRDC_2021-22/SCH/School Characteristics.csv"
df_c <- fread(file, select = c("COMBOKEY",
                               "SCH_GRADE_G08",
                               "SCH_STATUS_ALT",
                               "SCH_STATUS_SPED"))

# algebra I enrollment (grades 7 and 8 are reported jointly)
file = "../data/CRDC_2021-22/SCH/Algebra I.csv"
df_alg <- fread(file, select = c("COMBOKEY",
                                 "SCH_ALGENR_G0708_BL_M",
                                 "SCH_ALGENR_G0708_BL_F",
                                 "SCH_ALGENR_G0708_WH_M",
                                 "SCH_ALGENR_G0708_WH_F"))

# merge
crdc <- df_enr %>%
  left_join(df_c, by = "COMBOKEY") %>%
  left_join(df_alg, by = "COMBOKEY")

# missing values: not applicable (-9) becomes 0; other reserve codes become NA
crdc <- crdc %>%
  mutate(across(where(is.numeric), ~replace(., . == -9, 0)),
         across(where(is.numeric), ~replace(., . < 0, NA)))

# school id used in the CCD
crdc <- crdc %>%
  mutate(LEAID = str_pad(LEAID, 7, pad = "0"),
         SCHID = str_pad(SCHID, 5, pad = "0"),
         NCESSCH = paste0(LEAID, SCHID))

#==============================================================
# Load CCD data
#==============================================================

# grade 8 enrollment by race
file = "../data/CCD_2021-22/ccd_membership_21-22.csv"
mem <- fread(file, 
             select = c("NCESSCH", "GRADE", "RACE_ETHNICITY", "STUDENT_COUNT", "TOTAL_INDICATOR"),
             colClasses = list(character = "NCESSCH")) %>%
  filter(TOTAL_INDICATOR == "Category Set A - By Race/Ethnicity; Sex; Grade",
         GRADE == "Grade 8") %>%
  mutate(STUDENT_COUNT = as.numeric(STUDENT_COUNT)) %>%
  group_by(NCESSCH) %>%
  summarise(n_g8 = sum(STUDENT_COUNT, na.rm = TRUE),
            n_g8_black = sum(STUDENT_COUNT[RACE_ETHNICITY == "Black or African American"], na.rm = TRUE),
            n_g8_white = sum(STUDENT_COUNT[RACE_ETHNICITY == "White"], na.rm = TRUE))

# school directory
file = "../data/CCD_2021-22/ccd_directory_21-22.csv"
ccd <- fread(file, 
             select = c("NCESSCH", "SY_STATUS", "SCH_TYPE"),
             colClasses = list(character = "NCESSCH")) %>%
  mutate(NCESSCH = str_pad(NCESSCH, 12, pad = "0"))

#==============================================================
# School sample
#==============================================================

dat <- crdc %>%
  inner_join(ccd, by = "NCESSCH") %>%
  inner_join(mem, by = "NCESSCH") %>%
  mutate(n_alg = SCH_ALGENR_G0708_BL_M + SCH_ALGENR_G0708_BL_F +
           SCH_ALGENR_G0708_WH_M + SCH_ALGENR_G0708_WH_F,
         # share of Black and White students in algebra I (attributed to grade 8)
         share_alg = n_alg / (n_g8_black + n_g8_white)) %>%
  filter(# operational regular schools serving grade 8
         SCH_GRADE_G08 == "Yes",
         SY_STATUS == 1,
         SCH_TYPE == 1,
         JJ == "No",
         SCH_STATUS_ALT == "No",
         SCH_STATUS_SPED == "No",
         # at least 20 students in grade 8
         n_g8 >= 20,
         # valid algebra I enrollment (shares above 1 imply enrollment from grade 7)
         !is.na(share_alg),
         share_alg <= 1)

#==============================================================
# District sample
#==============================================================

dist <- dat %>%
  group_by(LEAID) %>%
  summarise(n_schools = n(),
            n_g8 = sum(n_g8),
            n_black = sum(n_g8_black),
            n_white = sum(n_g8_white),
            students_per_school = n_g8 / n_schools,
            share_black_white = (n_black + n_white) / n_g8,
            share_black = n_black / (n_black + n_white),
            share_alg_district = sum(n_alg) / (n_black + n_white),
            sd_share_alg = sd(share_alg),
            dissimilarity = 0.5 * sum(abs(n_g8_black / n_black - n_g8_white / n_white))) %>%
  # at least two schools, more than 75% Black and White, both groups present
  filter(n_schools >= 2,
         share_black_white > 0.75,
         share_black >= 0.05,
         share_black <= 0.95)

# size of the sample
nrow(dist)
mean(dist$n_schools)

# target sample: districts with 6 to 10 schools (the model has 9)
target <- dist %>%
  filter(n_schools >= 6,
         n_schools <= 10)

#==============================================================
# Values used in the model
#==============================================================

results <- target %>%
  summarise(districts = n(),
            schools = sum(n_schools),
            across(c(students_per_school, 
                     share_black, 
                     share_alg_district, 
                     sd_share_alg, 
                     dissimilarity), 
                   ~round(median(., na.rm = TRUE), 3), 
                   .names = "median_{.col}")) %>%
  pivot_longer(everything(), 
               names_to = "variable", 
               values_to = "value")
results

# save
write_csv(results, "output/district-sample.csv")
