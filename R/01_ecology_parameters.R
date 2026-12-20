# 01_ecology_parameters.R
# version 0.1 2026-12-18 Scott Akenhead
Create_ecology_parameters <- function() {
    # 1. description.
    #    There are multiple ecology parameters for each of multiple ecology modules.
    #    INITIAL_EGGS starts the YEARS long simulation that applies parameters
    #    in functions for survival as a function of habitat states.
    # 2. parameters. none
    # 3. input. Manual updates of this list. via UI eventually.
    # 4. code.
    ecology_parameters <- list(
        HABITAT_NAMES        = c("River", "Lake", "Ocean"),
        YEARS                = 10,    # years to simulate
        INITIAL_EGGS         = 1e6,   # start of simulation
        EGG_FLOW_LOW         = 1.0,   # start linear decline
        EGG_FLOW_LETHAL      = 0.2,   # low survival
        EGG_T_HIGH           = 18,    # start linear decline
        EGG_T_LETHAL         = 25,    # low survival
        EGG_MAX_SURVIVAL     = 0.5,   # max survival
        FRY_T_HIGH           = 15,    # start linear decline
        FRY_T_LETHAL         = 25,    # low survival
        FRY_MAX_SURVIVAL     = 0.3,   # max 300 per female spawner
        SMOLT_T_HIGH         = 15,    # start linear decline
        SMOLT_T_LETHAL       = 25,    # low survival
        SMOLT_FLOW_LOW       = 0.8,   # start linear decline
        SMOLT_FLOW_LETHAL    = 0.4,   # low survival
        SMOLT_MAX_SURVIVAL   = 0.2,   # max 60 per female spawner
        SPAWNER_MAX_SURVIVAL = 0.8,
        SPAWNER_T_HIGH       = 15,    # start linear decline
        SPAWNER_T_LETHAL     = 25,    # low survival
        SPAWNER_FECUNDITY    = 3000,  # applies to 50% females
        SPAWNER_MAX_EGGS     = 3e7    # capacity of spawning ground
    )
    # 5. output. Return the named list so targets stores it automatically.
    return(ecology_parameters)
}
