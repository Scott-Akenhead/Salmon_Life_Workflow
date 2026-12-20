# 03_egg_to_fry.R
# version 0.1, 2026-12-18, Scott Akenhead
Egg_to_fry <- function(eggs, habitat,ecology_parameters){
# 1. description
#    Calculate effect on survival of river habitat state
#    using Verhulst_survival(), where
#      (a) flow at threshold EGG_FLOW_LOW -> 90 %survival
#      (b) and at EGG_FLOW_LETHAL ->  10% survival.
#      (c) temperature at EGG_T_HIGH  -> 90% survival,
#      (d) and at EGG_T_LETHAL -> 10% survival.
#    Survival of eggs, not more than EGG_MAX_SURVIVAL
#    Egg density effect is in 07_spawner_to_egg
# 2. parameters
    ep = ecology_parameters[c('EGG_FLOW_LOW', 'EGG_FLOW_LETHAL', 'EGG_T_HIGH', 'EGG_T_LETHAL', 'EGG_MAX_SURVIVAL')] %>% unlist
# 3. input
    temp = habitat['Water_temp']
    flow = habitat['Water_flow']
# 4. code
    f_s = Verhulst_survival(flow, ep[1], ep[2])
    t_s = Verhulst_survival(temp, ep[3], ep[4])
    fry = (eggs * min(ep[5], t_s*f_s))  %>% as.numeric %>% round
# 5. output
    return(fry)
}
