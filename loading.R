library(tidyverse)
library(dplyr)


partd_2024 <- read_csv(
  "data/Medicare_Part_D_Prescribers_by_Provider_2024.csv",
  col_select = c(Prscrbr_NPI, Prscrbr_Type, Prscrbr_Type_Src, Prscrbr_State_Abrvtn,
                 Tot_Clms, Brnd_Tot_Clms, Brnd_Sprsn_Flag),
  col_types  = cols(Prscrbr_NPI = col_character())
)

partd_2024 %>% count(Brnd_Sprsn_Flag)

partd_2024 <- partd_2024 %>% mutate(brand_share = Brnd_Tot_Clms / Tot_Clms)

ggplot(partd_2024, aes(x = brand_share)) + geom_histogram()
#main histogram breaking down brand share

summary(partd_2024$brand_share)

partd_2024 %>%
  filter(brand_share == 1) %>%
  count(Brnd_Tot_Clms, sort = TRUE)