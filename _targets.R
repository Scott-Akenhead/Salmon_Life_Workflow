 # https://books.ropensci.org/targets/walkthrough.html#inspect-the-pipeline
#  to see the function and line number where tar_make fails:
#  targets::tar_load_globals(), targets::tar_traceback(abundance)

# packages required to define the pipeline
library(targets)
library(tarchetypes)
library(visNetwork)

# Packages for tasks
tar_option_set(packages =c('tidyr', 'ggplot2', 'dplyr', 'magrittr', 'quarto') )

# Read all functions
tar_source("R/") # Load habitat_data, Verhulst_survival, Egg_to_fry,.

list(
# 1. Parameters & Habitat targets (replaces saveRDS/readRDS)
    tar_target(ecology_parameters, Create_ecology_parameters() ),
    tar_target(habitat_data, Generate_habitat_data(ecology_parameters)),

# 2. Simulation step (calls Egg_to_fry -> ... -> Spawner_to_egg in a loop)
    tar_target(abundance, Run_simulation(habitat_data, ecology_parameters)),

# 3. Plots & Final Report
    tar_target(plots, Generate_plots(abundance)),
    tar_quarto(report, "First_Salmon_Life_Workflow.qmd")
)

