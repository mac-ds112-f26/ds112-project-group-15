# Download the raw data for the project into data/raw/
# Run this script once from the project folder (open project.Rproj first).
# The report (index.qmd) reads the saved files, so it does not need internet access.

library(tidyverse)

# 1. Long Beach Animal Care Services intake and outcome records
#    Source: City of Long Beach, shared through TidyTuesday (2025-03-04)
longbeach_raw <- read_csv("https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-03-04/longbeach.csv")
write_csv(longbeach_raw, "data/raw/longbeach.csv")

# 2. Austin Animal Center outcome records (cats and dogs only)
#    Source: City of Austin Open Data Portal, downloaded through its API
#    Dataset: "Austin Animal Center Outcomes (10/01/2013 to 05/05/2025)"
#    https://data.austintexas.gov/d/9t4d-g238
austin_url <- "https://data.austintexas.gov/resource/9t4d-g238.csv?$where=animal_type%20in(%27Cat%27,%27Dog%27)&$limit=200000"
austin_raw <- read_csv(austin_url)
write_csv(austin_raw, "data/raw/austin_outcomes.csv")
