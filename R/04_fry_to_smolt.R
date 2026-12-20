# 04_fry_to_smolt.R
# version 0.1, 2026-12-17, Scott Akenhead

Fry_to_smolt <- function(fry, habitat, ecology_parameters) {
# 1. description
#    Survival in lake habitat declines linearly from
#    FRY_MAX_SURVIVAL when temperature exceeds FRY_T_HIGH
#    to zero above FRY_T_LETHAL
#    Warning: extermination at or above FRY_T_LETHAL
# 2. parameters
    ep = ecology_parameters[ c("FRY_T_HIGH", "FRY_T_LETHAL", "FRY_MAX_SURVIVAL")]  %>% unlist
# 3. input.
    hs = habitat['Water_temp']
# 4. code
    t_s = Habitat_linear_survival(hs, ep[1], ep[2])
    smolts <- (fry*ep[3]*t_s) %>% as.numeric %>% round
    #  or maybe fry*min(max_s, t_s)
# 5. output. smolts surviving from fry in.
    return(smolts)
}
