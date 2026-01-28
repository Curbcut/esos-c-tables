# table1_ecosystem_services.R
# ==============================================================================
#
# WHAT IS THIS TABLE?
# The 7 main ecosystem service categories. These are the "bubbles" users see
# on the landing page (PDF pages 5-10).
#
# COLUMNS:
#
#   id
#     - Unique identifier (the raster layer `id`)
#     - Used in ALL other tables to reference this ES
#     - Never shown to users
#
#   name
#     - Display name shown in the UI
#     - Appears inside the bubbles on landing page (PDF page 5)
#
#   description
#     - Brief explanation of what this ES is
#     - Shown when user clicks an ES bubble to learn more (PDF page 10)
#
# ==============================================================================
library(tidyverse)

ecosystem_services <- tribble(
  ~id                , ~name                     , ~description                                               ,

  "crop_pollination" , "Crop Pollination"        , "Pollination services supporting agricultural production." ,
  "TKTK"             , "Nutrient Retention"      , "TKTK"                                                     ,
  "TKTK"             , "Flood Regulation"        , "TKTK"                                                     ,
  "TKTK"             , "Carbon Storage"          , "TKTK"                                                     ,
  "TKTK"             , "Sediment Retention"      , "TKTK"                                                     ,
  "TKTK"             , "Freshwater Provision"    , "TKTK"                                                     ,
  "TKTK"             , "Nature-based Recreation" , "TKTK"                                                     ,
)

write_csv(ecosystem_services, "tables/ecosystem_services.csv")
cat("✓ Created ecosystem_services.csv\n")

# validate_ecosystem_services.R
es <- read_csv("tables/ecosystem_services.csv", show_col_types = FALSE)

stopifnot(!any(duplicated(es$id)))
stopifnot(!any(is.na(es$id)))

cat("✓ Valid. Copy-paste these es_id values:\n\n")
cat(paste0('"', es$id, '"'), sep = "\n")
