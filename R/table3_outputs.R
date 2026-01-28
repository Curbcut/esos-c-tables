# table3_outputs.R
# ==============================================================================
#
# WHAT IS THIS TABLE?
# Model outputs (PDF page 11): supply, demand, realized, gap, and biophysical
# states.
#
# NOTE: This table only defines WHAT the outputs are. We define them once, and
# they can then be linked to many ES. The STAGE (supply/demand/realized/gap) is
# defined in table5_es_output_links.
#
# COLUMNS:
#
#   id
#     - Unique identifier (the raster layer `id`)
#     - Used in table5_es_output_links to connect outputs to ES
#     - Never shown to users
#
#   name
#     - Display name shown in the UI
#     - Appears in grey bubbles in framework diagram (PDF pages 14-15, 27, 39-42, 45-47)
#
#   description
#     - Brief explanation of what this output represents
#     - Shown when user clicks on an output to learn more
#
#   is_layer
#     - TRUE if this output can be viewed as a map layer
#     - FALSE if it's metadata only (no map)
#
# ==============================================================================
library(tidyverse)

outputs <- tribble(
  ~id                   , ~name                           , ~description                                               , ~is_layer ,

  # ========== CROP POLLINATION OUTPUTS ==========

  "poll_sufficiency"    , "Pollination Sufficiency"       , "Index of pollinator availability relative to crop needs." , TRUE      ,
  "pop_fed"             , "Population to be Fed"          , "Number of people fed by pollinated crop production."      , FALSE     ,
  "farming_livelihoods" , "Farming Livelihoods"           , "Agricultural jobs dependent on pollination services."     , FALSE     ,
  "farmer_income"       , "Farmer Income"                 , "Economic value to farmers from pollinated crops."         , FALSE     ,

  # Individual crops - production (PDF page 15: ~17 crops)
  "apple_prod"          , "Apple - Production"            , "Apple yield from pollinated production."                  , FALSE     ,
  "blueberry_prod"      , "Blueberry - Production"        , "Blueberry yield from pollinated production."              , FALSE     ,
  "TKTK1"               , "Cherry - Production"           , "TKTK"                                                     , FALSE     ,
  # TODO: Add remaining pollination-dependent crops (production)

  # Individual crops - nutrients (PDF page 15: ~17 crops)
  "TKTK2"               , "Apple - Nutrients"             , "TKTK"                                                     , FALSE     ,
  "TKTK3"               , "Blueberry - Nutrients"         , "TKTK"                                                     , FALSE     ,
  "TKTK4"               , "Cherry - Nutrients"            , "TKTK"                                                     , FALSE     ,
  # TODO: Add remaining pollination-dependent crops (nutrients)

  # ========== FLOOD REGULATION OUTPUTS ==========

  "TKTK5"               , "Runoff Retention"              , "TKTK"                                                     , FALSE     ,
  "TKTK6"               , "Runoff Potential"              , "TKTK"                                                     , FALSE     ,
  "TKTK7"               , "People in Flood Areas"         , "TKTK"                                                     , FALSE     ,
  "TKTK8"               , "Infrastructure in Flood Areas" , "TKTK"                                                     , FALSE     ,
  "TKTK9"               , "Realized Flood Benefit Index"  , "TKTK"                                                     , FALSE     ,

  # ========== NUTRIENT RETENTION OUTPUTS ==========

  "TKTK10"              , "Avoided N Export"              , "TKTK"                                                     , FALSE     ,
  "TKTK11"              , "Avoided P Export"              , "TKTK"                                                     , FALSE     ,
  "TKTK12"              , "N Export"                      , "TKTK"                                                     , FALSE     ,
  "TKTK13"              , "P Export"                      , "TKTK"                                                     , FALSE     ,
  "TKTK14"              , "Water Quality (N)"             , "TKTK"                                                     , FALSE     ,
  "TKTK15"              , "Water Quality (P)"             , "TKTK"                                                     , FALSE     ,
  "TKTK16"              , "Population Downstream"         , "TKTK"                                                     , FALSE     ,
  "TKTK17"              , "Avoided Export (realized)"     , "TKTK"                                                     , FALSE     ,
  "TKTK18"              , "Water Quality (realized)"      , "TKTK"                                                     , FALSE     ,

  # ========== CARBON STORAGE OUTPUTS ==========
  # TODO: Add carbon storage outputs

  # ========== SEDIMENT RETENTION OUTPUTS ==========
  # TODO: Add sediment retention outputs

  # ========== FRESHWATER PROVISION OUTPUTS ==========
  # TODO: Add freshwater provision outputs

  # ========== NATURE RECREATION OUTPUTS ==========
  # TODO: Add nature recreation outputs
)

write_csv(outputs, "tables/outputs.csv")
cat("✓ Created outputs.csv\n")

# Validate
outputs <- read_csv("tables/outputs.csv", show_col_types = FALSE)

stopifnot(!any(duplicated(outputs$id)))
stopifnot(!any(is.na(outputs$id)))

cat("✓ Valid. Copy-paste these output_id values:\n\n")
cat(paste0('"', outputs$id, '"'), sep = "\n")
