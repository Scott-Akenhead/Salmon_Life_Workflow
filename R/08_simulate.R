# 08_simulate.R
# version [0.1.2] 2026-12-18 Scott Akenhead
# Run_simulation()  Loops 1 to YEARS using functions 03 to 07

# Step 7. Simulation Loop
#```{r}
#| label: simulate
Run_simulation <- function(habitat_data, ecology_parameters) {
# 1. description.
#    Execute life-stage functions sequentially across YEARS.
# 2. parameters.
  years = ecology_parameters$YEARS %>% unlist
  eggs = ecology_parameters$INITIAL_EGGS %>% unlist
# 3. input.
#    habitat_data and ecology_parameters.
# 4. code.
  abundance = matrix(nrow=years, ncol=6) # results
  colnames(abundance) <- c('Year','Eggs','Fry','Smolts', 'Adults', 'Spawners')
  abundance[ ,1] = 1:years
  abundance[1,2] = eggs

  for (year in 1:years) {
#    Determine states all habitats this year
    river = with(habitat_data,
            which(Habitat_name == "River" & Year == year)) %>%
            habitat_data[., -c(1,2)] %>% unlist
    lake =  with(habitat_data,
            which(Habitat_name == "Lake" & Year == year)) %>%
            habitat_data[., -c(1,2)] %>% unlist
    ocean = with(habitat_data,
            which(Habitat_name == "Ocean" & Year == year)) %>%
            habitat_data[., -c(1,2)] %>% unlist
#    Execute the life stage chain.
    fry      <- Egg_to_fry(      eggs,    river, ecology_parameters)
    smolts   <- Fry_to_smolt(    fry,     lake,  ecology_parameters)
    adults   <- Smolt_to_adult(  smolts,  ocean, ecology_parameters)
    spawners <- Adult_to_spawner(adults,  river, ecology_parameters)
    eggs     <- Spawner_to_egg(  spawners,river, ecology_parameters)
#     Store results for the year
    if (year < years) abundance[year+1, 2] = eggs # start of year, not end
    abundance[year, c(3:6)] <- c(fry, smolts, adults, spawners)
  }
# 5. output
#    Matrix of annual abundance by life stage.
  return(abundance)
}
