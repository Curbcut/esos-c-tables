# table5_es_output_links.R
# ==============================================================================
#
# WHAT IS THIS TABLE?
# Connects OUTPUTS to ECOSYSTEM SERVICES and defines their STAGE in the
# supply → demand → realized flow (PDF page 11).
#
# This is also where you define GROUPED outputs (e.g., the ~17 pollination
# crops that appear under "Production" and "Nutrients" categories - PDF page 15).
#
# COLUMNS:
#
#   es_id
#     - Must match an `id` from table1_ecosystem_services
#     - Copy-paste from table1 validation output to avoid typos!
#
#   output_id
#     - Must match an `id` from table3_outputs
#     - Copy-paste from table3 validation output to avoid typos!
#
#   stage
#     - Where this output sits in the flow (PDF page 11):
#       "supply"       = Potential ES (left grey bubble)
#       "demand"       = Potential Beneficiaries (middle grey bubble)
#       "realized"     = Realized ES (right grey bubble)
#       "gap"          = Service gap (what's lost/not realized)
#       "potential_bio" = Potential biophysical state (bottom left, mitigation only)
#       "realized_bio"  = Realized biophysical outcomes (bottom right, mitigation only)
#
#   group
#     - Optional. Use to group related outputs in the UI (PDF page 15)
#     - Example: "poll_crops" groups all 17 pollination-dependent crops
#     - Set to NA if not grouped
#
#   category
#     - Optional. Subdivision within a group (PDF page 15)
#     - Example: "production" vs "nutrients" within poll_crops
#     - Set to NA if not categorized
#
#   source_url
#     - URL to data source or map viewer (or NA if none)
#
# ==============================================================================
library(tidyverse)

# Load valid IDs from previous tables (prevents typos!)
es_ids <- read_csv("tables/ecosystem_services.csv", show_col_types = FALSE)$id
output_ids <- read_csv("tables/outputs.csv", show_col_types = FALSE)$id

es_output_links <- tribble(
  ~es_id             , ~output_id         , ~stage          , ~group       , ~category    , ~source_url ,

  # ========== CROP POLLINATION (PDF pages 14-15) ==========

  # Supply (left side of framework)
  "crop_pollination" , "poll_sufficiency" , "supply"        , NA           , NA           , NA          ,

  # Demand (middle of framework)
  "crop_pollination" , "TKTK1"            , "demand"        , NA           , NA           , NA          ,
  "crop_pollination" , "TKTK2"            , "demand"        , NA           , NA           , NA          ,

  # Realized - aggregate
  "crop_pollination" , "TKTK3"            , "realized"      , NA           , NA           , NA          ,

  # Realized - individual crops, GROUPED (PDF page 15)
  "crop_pollination" , "TKTK4"            , "realized"      , "poll_crops" , "production" , NA          ,
  "crop_pollination" , "TKTK5"            , "realized"      , "poll_crops" , "production" , NA          ,
  "crop_pollination" , "TKTK1"            , "realized"      , "poll_crops" , "production" , NA          ,
  "crop_pollination" , "TKTK2"            , "realized"      , "poll_crops" , "nutrients"  , NA          ,
  "crop_pollination" , "TKTK3"            , "realized"      , "poll_crops" , "nutrients"  , NA          ,
  "crop_pollination" , "TKTK4"            , "realized"      , "poll_crops" , "nutrients"  , NA          ,
  # TODO: Add remaining crops

  # ========== FLOOD REGULATION (PDF pages 27, 39-42) ==========

  "TKTK2"            , "TKTK6"            , "supply"        , NA           , NA           , NA          ,
  "TKTK2"            , "TKTK7"            , "potential_bio" , NA           , NA           , NA          ,
  "TKTK2"            , "TKTK8"            , "demand"        , NA           , NA           , NA          ,
  "TKTK2"            , "TKTK9"            , "demand"        , NA           , NA           , NA          ,
  "TKTK2"            , "TKTK10"           , "realized"      , NA           , NA           , NA          ,
  "TKTK3"            , "TKTK11"           , "realized_bio"  , NA           , NA           , NA          ,

  # ========== NUTRIENT RETENTION (PDF pages 45-47) ==========

  "TKTK3"            , "TKTK12"           , "supply"        , NA           , NA           , NA          ,
  "TKTK3"            , "TKTK13"           , "supply"        , NA           , NA           , NA          ,
  "TKTK3"            , "TKTK14"           , "gap"           , NA           , NA           , NA          ,
  "TKTK3"            , "TKTK15"           , "gap"           , NA           , NA           , NA          ,

  # ========== CARBON STORAGE ==========
  # TODO: Add carbon storage output links

  # ========== SEDIMENT RETENTION ==========
  # TODO: Add sediment retention output links

  # ========== FRESHWATER PROVISION ==========
  # TODO: Add freshwater provision output links

  # ========== NATURE RECREATION ==========
  # TODO: Add nature recreation output links
)

write_csv(es_output_links, "tables/es_output_links.csv")
cat("✓ Created es_output_links.csv\n")

# Validate
es_output_links <- read_csv(
  "tables/es_output_links.csv",
  show_col_types = FALSE
)

valid_stages <- c(
  "supply",
  "demand",
  "realized",
  "gap",
  "potential_bio",
  "realized_bio"
)

invalid_es <- setdiff(es_output_links$es_id, es_ids)
invalid_outputs <- setdiff(es_output_links$output_id, output_ids)
invalid_stages <- setdiff(es_output_links$stage, valid_stages)

if (length(invalid_es) > 0) {
  stop("Invalid es_id: ", paste(invalid_es, collapse = ", "))
}
if (length(invalid_outputs) > 0) {
  stop("Invalid output_id: ", paste(invalid_outputs, collapse = ", "))
}
if (length(invalid_stages) > 0) {
  stop(
    "Invalid stage (must be supply/demand/realized/gap/potential_bio/realized_bio): ",
    paste(invalid_stages, collapse = ", ")
  )
}

cat("✓ Valid. Summary:\n\n")
es_output_links |>
  count(es_id, stage) |>
  pivot_wider(names_from = stage, values_from = n, values_fill = 0) |>
  print()
