# 09_plots.R
# version 0.1, 2026-12-17, Scott Akenhead
Generate_plots <- function(abundance) {
# 1. description
#    produces a list containing plots for time-series of
#    (1) juvenile and
#    (2) adult life stages.
# 2. parameters
# 3. input
#    argument is abundance matrix from 08_simulate.R
# 4. code
plot_data <- abundance %>% as.data.frame %>%
    pivot_longer(cols = -Year, names_to = "life_stage",
                 values_to = "abundance") %>%
    mutate(life_stage = factor(life_stage,
           levels=c('Eggs','Fry','Smolts','Adults','Spawners')))

#    Plot 1: Freshwater/Estuary Cohorts
  p_juveniles <- ggplot(
    filter(plot_data, life_stage %in% c("Fry", "Smolts")),
      aes(x = Year, y = abundance, color = life_stage)) +
  geom_line(linewidth = 1.2) + geom_point() +  theme_bw() +
  labs(title = "Fry and Smolt Abundance Time Series",
       x = "Simulation Year", y = "Count")

#    Plot 2: Returning Spawning Adults
  p_adults <- ggplot(
    filter(plot_data, life_stage %in% c('Adults','Spawners')),
    aes(x = Year, y = abundance,color = life_stage)) +
  geom_line(linewidth = 1.2) + geom_point() + theme_bw() +
  labs(title = "Adult and Spawner Abundance Time Series",
       x = "Simulation Year", y = "Count")
# 5. output. Named list of ggplot objects.
  return(list(juveniles = p_juveniles, adults = p_adults))
}
