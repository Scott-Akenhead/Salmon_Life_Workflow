# 05_smolt_to_adult.R
# version 0.1 2026-12-17 Scott Akenhead
Smolt_to_adult <- function(smolts, habitat, ecology_parameters) {
# 1. description
#    Smolt to adult return, SAR, varies with ocean state:
#    marine heat waves: SMOLT_T_HIGH,   SMOLT_T_LETHAL
#    circulation:       SMOLT_FLOW_LOW, SMOLT_FLOW_LETHAL
# 2. parameters
    ep = ecology_parameters[c(
        'SMOLT_T_HIGH',   'SMOLT_T_LETHAL',
        'SMOLT_FLOW_LOW', 'SMOLT_FLOW_LETHAL',
        'SMOLT_MAX_SURVIVAL' )]  %>% unlist
# 3. input
    # habitat state
    temperature = habitat['Water_temp']
    flow =        habitat['Water_flow']
# 4. code.  survival from habitat
    t_s = Verhulst_survival(temperature, ep[1], ep[2])
    f_s = Verhulst_survival(flow,        ep[3], ep[4])
    # overall. survival =< SMOLT_MAX_SURVIVAL
    adults = (smolts * min(ep[5], t_s * f_s))  %>% round
# 5. output
    return(adults)
}
