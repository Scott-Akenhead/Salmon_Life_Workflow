# 02_habitat.R
# version 0.1, 2026-12-17, Scott Akenhead
Generate_habitat_data <- function(ecology_parameters){
# 1. description
#    Generate a mock-up of habitat datasets.
#    Build data.frame of values by variables by years by habitats.
#    Use uniform random values for water_temp and flow.
# 2. parameters
  HABITAT_NAMES <- ecology_parameters[[1]] # 'River','Lake','Ocean'
  YEARS         <- ecology_parameters[[2]] # 10
# 3. input. none, this place-holder precedes actual data.
# 4. code.
  n_yh = YEARS * length(HABITAT_NAMES) # number of rows.
  habitat_data <- data.frame(
    Year =         rep(1:YEARS, each = length(HABITAT_NAMES)),
    Habitat_name = rep(HABITAT_NAMES, times = YEARS),
    Water_temp = runif(n_yh, min = 15,  max = 24)  |> round(2),
    Water_flow = runif(n_yh, min = 0.5, max = 2.5) |> round(2)
  )
# 5. output
  return(habitat_data)
}
