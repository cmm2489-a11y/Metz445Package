library(tidyverse)

#read the csv file
Flagstaff_Weather <- read.csv("data-raw/Pulliam_Airport_Weather_Station.csv")

#clean up the variables of interest and convert to the correct data types
Flagstaff_Weather <- Flagstaff_Weather %>%
  select(DATE, PRCP, SNOW, TMAX) %>%
  drop_na() %>%
  mutate(PRCP = as.numeric(PRCP),
         SNOW = as.numeric(SNOW),
         TMAX = as.numeric(TMAX)) %>%
  mutate(DATE = lubridate::ymd(DATE)) %>%
  filter(DATE >= as.Date("2015-01-01"))

#save the data frame as Flagstaff_Weather.rda
usethis::use_data(Flagstaff_Weather)
