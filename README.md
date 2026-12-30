# tracking-and-segregation-code

Replication code for the paper "Within-School Tracking, School Choice, and Segregation Dynamics: An Extension of Schelling-Type Models" by Joao M. Souto-Maior, accepted at *American Behavioral Scientist*.

This folder contains the code required to replicate all results reported in the paper and its Online Supplement. Data used in the plots are generated through NetLogo simulations. The .R scripts assume a data/ directory located in parallel to this code folder. Simulated .csv files are not included due to file size constraints, but can be fully reproduced using the NetLogo model provided (see the BehaviorSpace tab).

## Steps

1. Open `model/model-tracking.nlogox` in NetLogo 7.0.4 and run the experiments in the BehaviorSpace tab. Save the table output of each experiment as `data/simulations/[experiment name].csv`. The random seed of each run is its run number, so the experiments reproduce the runs reported in the paper.
2. Run the .R scripts from this folder. Figures are saved in `figures/` and tables in `output/`.

| Script | Results in the paper | Experiments |
|---|---|---|
| `0_intro-example.R` | Figure 1 (numbers) | none |
| `1_district-sample.R` | Table 1 (district values) | none (CRDC and CCD data) |
| `2_main.R` | Table 2, Figure 2, Tables S2 and S3 | `main`, `benchmark` |
| `3_main-by-achievement.R` | Figure 3 | `main-by-achievement`, `main-by-achievement-benchmark` |
| `4_sens-homophily.R` | Figure 4 | `sens-homophily` |
| `5_sens-information.R` | Figure 5 | `sens-information` |
| `6_sens-achievement-gap.R` | Figure 6 | `sens-achievement-gap` |
| `7_sens-achievement-gap-by-information.R` | Figure 7 | `sens-achievement-gap-by-information` |
| `8_sens-racial-preference.R` | Figure S1 | `sens-racial-preference` |
| `9_sens-satisfaction-threshold.R` | Figure S2 | `sens-satisfaction-threshold` |
| `10_sens-contact-weight.R` | Figure S3 | `sens-contact-weight-low`, `sens-contact-weight-high` |
| `11_sens-achievement-preference.R` | Figure S4 | `sens-achievement-preference` |
| `12_sens-outcome-weight.R` | Figure S5 | `sens-outcome-weight` |
| `13_sens-vacancy.R` | Figures S6 and S12 | `sens-vacancy` |
| `14_sens-advanced-share.R` | Figure S7 | `sens-advanced-share` |
| `15_sens-achievement-gap-by-homophily.R` | Figure S8 | `sens-achievement-gap-by-homophily` |
| `16_sens-homophily-by-information.R` | Figure S9 | `sens-homophily-by-information` |
| `17_sens-racial-composition.R` | Figure S10 | `sens-racial-composition`, `benchmark` |
| `18_sens-heterogeneous-tracking.R` | Figure S11 | `sens-heterogeneous-tracking`, `main`, `benchmark` |

## Datasets

`1_district-sample.R` uses two public datasets, which are not included in this repository:

- Civil Rights Data Collection (CRDC), 2021-22, U.S. Department of Education, Office for Civil Rights (https://civilrightsdata.ed.gov). Files in `data/CRDC_2021-22/SCH/`: `Enrollment.csv`, `School Characteristics.csv`, and `Algebra I.csv`.
- Common Core of Data (CCD), 2021-22, National Center for Education Statistics (https://nces.ed.gov/ccd/files.asp). Files in `data/CCD_2021-22/`: school membership (`ccd_membership_21-22.csv`) and school directory (`ccd_directory_21-22.csv`).
