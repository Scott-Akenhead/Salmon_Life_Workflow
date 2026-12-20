# 07_spawner_to_egg.R
# version 0.1, 2026-12-17, Scott Akenhead

Spawner_to_egg <- function(spawners, habitat, ecology_parameters) {
# 1. description
#    BH model to constrain eggs to a maximum.
#    assume females are 1/2 of spawners
# 2.  parameters
  r =  ecology_parameters$SPAWNER_FECUNDITY  %>% unlist  # per female
  k =  ecology_parameters$SPAWNER_MAX_EGGS   %>% unlist # capacity
# 3. input.
#     none. habitat effects are in egg to fry survival
# 4. code
  eggs = Beverton_Holt(spawners/2, r,k) %>% round
# 5. output
  return(eggs)
}
