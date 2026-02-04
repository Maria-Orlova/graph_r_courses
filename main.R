library(tidyverse)
library(here)

gss_cat

class(gss_cat$tvhours)

tv_hours_table <- 
  gss_cat %>% 
  filter(age >= 30) %>% 
  group_by(marital) %>% 
  summarise(mean_tv_hours = round(mean(tvhours, na.rm = T), 2)) %>% 
  view()

write_csv(tv_hours_table, here("TV_hours_by_Marital.csv"))
