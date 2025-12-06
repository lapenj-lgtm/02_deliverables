library(dplyr)
health_df <- readxl::read_xlsx("M:/ISA 401/Data/Final Project/2025 County Health Rankings Data - v4.xlsx",
                               sheet = "Select Measure Data",)
colnames(health_df) <- health_df[1,]
health_df <- health_df [-1,] #change column name
# df of low birth weight, completed high school, and some college in county.
health_birth_hs_df <- health_df %>% select("State", "County", "% Low Birth Weight", 
                                           "% Completed High School", "% Some College")


food_access_df <- readxl::read_xlsx("M:/ISA 401/Data/Final Project/FoodAccessResearchAtlasData2019.xlsx", 
                                    sheet = "Food Access Research Atlas")
# change column names
food_access_df <- food_access_df %>%
  rename(
    'Population' = 'Pop2010',
    'Housing_units' = 'OHU2010',
    'From_Market_Miles1_10' = 'LAPOP1_10', #1 for Urban, 10 for rural
    '%From_Market_Miles1' = 'lapop1share',
    '%No_Vehicle_Miles1' = 'lahunv1share',
    '%No_Vehicle_Miles10' = 'lahunv10share',
    '%From_Market_Miles20' = 'lapop20share',
  )
food_access_market_df <- food_access_df %>% dplyr::select(
  "CensusTract", "State", "County", "Population", "Housing_units", "PovertyRate",
  'From_Market_Miles1_10', '%From_Market_Miles1', '%No_Vehicle_Miles1',
  '%No_Vehicle_Miles10', '%From_Market_Miles20')

library(dplyr)

unemployment_df$County[unemployment_df$County == "Dona Ana County"] <- "Doña Ana County"



food_access_df <- food_access_df %>%
  rename( "From_Market_Miles1_10" = "%From_Market_Miles1_10")

mean(food_access_market_df)

food_prices_df <- readxl::read_xlsx("M:/ISA 401/Data/Final Project/MMG2025_Data_ToShare/MMG2025_2019-2023_food_prices.xlsx", 
                                    sheet = "County")
food_prices_df["County, State"] <- as.character(food_prices_df["County, State"])
# Split county and state
library(tidyr)
food_prices_df <- food_prices_df %>%
  separate("County, State", into = c("County", "State"), sep = ", ", remove = TRUE)


unemployment_df <- readxl::read_xlsx("M:/ISA 401/Data/Final Project/Unemployment_county.xlsx")
colnames(unemployment_df) <- unemployment_df[1,]
unemployment_df <- unemployment_df [-1,] #change column name
# Split county and state
library(tidyr)
unemployment_df <- unemployment_df %>%
  separate("County Name/State Abbreviation", into = c("County", "State"), sep = ", ", remove = TRUE)
unemployment_rate_df <- unemployment_df %>% dplyr::select("State", "County", "Unemployment Rate (%)")


feeding_gap_df <- readxl::read_xlsx("C:/Users/lapenj/Downloads/MMG2025_Data_ToShare/MMG2025_2019-2023_Data_To_Share.xlsx", 
                                    sheet = "County")

write.csv(health_birth_hs_df, file = "health.csv")

write.csv(food_access_market_df, file = "market_access.csv")

write.csv(unemployment_rate_df, file = "unemploy_rate.csv")

write.csv(food_prices_df, file = "food_prices.csv")
