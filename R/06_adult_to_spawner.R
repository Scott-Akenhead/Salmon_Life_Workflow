# 06_adult_to_spawner.R
# version 0.1, 2026-12-17, Scott Akenhead
Adult_to_spawner <- function(adults, habitat, ecology_parameters) {
# 1. description
#    The major environmental effect for adult to spawner survival
#    is river temperature during upstream migration. Sigmoid effect.
# 2. parameters.
    ep = ecology_parameters[c('SPAWNER_T_HIGH', 'SPAWNER_T_LETHAL', 'SPAWNER_MAX_SURVIVAL')] %>% unlist
# 3. input
    temperature = habitat['Water_temp']
# 4. code
    t_s = Verhulst_survival(temperature, ep[1],ep[2])
    spawners= (adults * min(ep[3], t_s)) %>% round # fraction surviving
# 5. output
    return(spawners)
}
