# table2_factors.R
# ==============================================================================
#
# WHAT IS THIS TABLE?
# Input variables used in ES models. These appear in the left side of the
# framework diagram (PDF page 11) as "Human factors" and "Biophysical factors".
#
# COLUMNS:
#
#   id
#     - Unique identifier (the raster layer `id`)
#     - Used in table4_es_factor_links to connect factors to ES
#     - Never shown to users
#
#   name
#     - Display name shown in the UI
#     - Appears in the framework diagram (PDF pages 14, 27, 45)
#
#   category
#     - Either "human" or "biophysical"
#     - "human" = Management factors (yellow box, PDF page 11)
#     - "biophysical" = Biophysical factors (blue box, PDF page 11)
#
#   is_layer
#     - TRUE if this factor can be viewed as a map layer
#     - FALSE if it's metadata only (no map)
#
# ==============================================================================
library(tidyverse)

factors <- tribble(
  ~id      , ~name                                  , ~category     , ~is_layer ,

  # ========== HUMAN FACTORS (Management - can be changed) ==========

  "lulc"   , "Land Use"                             , "human"       , TRUE      ,
  "TKTK1"  , "Level of Crop Pollination-Dependency" , "human"       , FALSE     ,
  "TKTK2"  , "Crop Yield (tons/area)"               , "human"       , FALSE     ,
  "TKTK3"  , "N & P Load"                           , "human"       , FALSE     ,
  "TKTK4"  , "Aboveground Biomass"                  , "human"       , FALSE     ,
  "TKTK5"  , "Belowground Biomass"                  , "human"       , FALSE     ,
  "TKTK6"  , "Soil Carbon Stock"                    , "human"       , FALSE     ,
  "TKTK7"  , "Impervious Surface"                   , "human"       , FALSE     ,
  "TKTK8"  , "Population Density"                   , "human"       , FALSE     ,
  "TKTK9"  , "Cropland and Built-up"                , "human"       , FALSE     ,
  "TKTK10" , "Road Density"                         , "human"       , FALSE     ,

  # ========== BIOPHYSICAL FACTORS (cannot be changed) ==========

  "TKTK11" , "Rainfall"                             , "biophysical" , FALSE     ,
  "TKTK12" , "Topography"                           , "biophysical" , FALSE     ,
  "TKTK13" , "Hydrologic Soil Groups"               , "biophysical" , FALSE     ,
  "TKTK14" , "Watershed Boundaries"                 , "biophysical" , FALSE     ,
  "TKTK15" , "Soil Type"                            , "biophysical" , FALSE     ,
)

write_csv(factors, "tables/factors.csv")
cat("✓ Created factors.csv\n")

# Validate
factors <- read_csv("tables/factors.csv", show_col_types = FALSE)

stopifnot(!any(duplicated(factors$id)))
stopifnot(!any(is.na(factors$id)))
stopifnot(all(factors$category %in% c("human", "biophysical")))

cat("✓ Valid. Copy-paste these factor_id values:\n\n")
cat(paste0('"', factors$id, '"'), sep = "\n")
