# table4_es_factor_links.R
# ==============================================================================
#
# WHAT IS THIS TABLE?
# Connects FACTORS to ECOSYSTEM SERVICES. This defines:
#   - Which factors appear in the framework diagram for each ES
#   - Whether they are MODEL INPUTS (solid line) or RELATED (dashed line)
#
# PDF pages 14, 17-23
#
# COLUMNS:
#
#   es_id
#     - Must match an `id` from table1_ecosystem_services
#     - Copy-paste from table1 validation output to avoid typos!
#
#   factor_id
#     - Must match an `id` from table2_factors
#     - Copy-paste from table2 validation output to avoid typos!
#
#   link_type
#     - "model_input" = Direct input to the model (solid line, PDF page 17)
#     - "related" = Affects the ES but not a direct model input (dashed line, PDF page 19)
#
#   source_url
#     - URL to data source (or NA if none)
#     - NOTE: Can some factor have a different sources for different ES?
#
# ==============================================================================
library(tidyverse)

# Load valid IDs from previous tables (prevents typos!)
es_ids <- read_csv("tables/ecosystem_services.csv", show_col_types = FALSE)$id
factor_ids <- read_csv("tables/factors.csv", show_col_types = FALSE)$id

es_factor_links <- tribble(
  ~es_id             , ~factor_id , ~link_type    , ~source_url                       ,

  # ========== CROP POLLINATION (PDF pages 14, 17-23) ==========

  "crop_pollination" , "lulc"     , "model_input" , "https://www.agr.gc.ca/atlas/aci" ,
  "crop_pollination" , "TKTK1"    , "model_input" , NA                                ,
  "crop_pollination" , "TKTK2"    , "model_input" , NA                                ,
  "crop_pollination" , "TKTK3"    , "model_input" , NA                                ,
  "crop_pollination" , "TKTK4"    , "related"     , NA                                ,
  "crop_pollination" , "TKTK5"    , "related"     , NA                                ,

  # ========== FLOOD REGULATION (PDF pages 27-42) ==========

  "TKTK1"            , "TKTK6"    , "model_input" , NA                                ,
  "TKTK1"            , "TKTK7"    , "model_input" , NA                                ,
  "TKTK1"            , "TKTK8"    , "model_input" , NA                                ,
  "TKTK1"            , "TKTK9"    , "model_input" , NA                                ,
  "TKTK1"            , "TKTK10"   , "related"     , NA                                ,
  "TKTK1"            , "TKTK11"   , "related"     , NA                                ,

  # ========== NUTRIENT RETENTION (PDF pages 43-55) ==========

  "TKTK2"            , "TKTK12"   , "model_input" , NA                                ,
  "TKTK2"            , "TKTK13"   , "model_input" , NA                                ,
  "TKTK2"            , "TKTK14"   , "related"     , NA                                ,
  "TKTK2"            , "TKTK15"   , "related"     , NA                                ,

  # ========== CARBON STORAGE ==========
  # TODO: Add carbon storage factor links

  # ========== SEDIMENT RETENTION ==========
  # TODO: Add sediment retention factor links

  # ========== FRESHWATER PROVISION ==========
  # TODO: Add freshwater provision factor links

  # ========== NATURE RECREATION ==========
  # TODO: Add nature recreation factor links
)

write_csv(es_factor_links, "tables/es_factor_links.csv")
cat("✓ Created es_factor_links.csv\n")

# Validate
es_factor_links <- read_csv(
  "tables/es_factor_links.csv",
  show_col_types = FALSE
)

invalid_es <- setdiff(es_factor_links$es_id, es_ids)
invalid_factors <- setdiff(es_factor_links$factor_id, factor_ids)
invalid_link_types <- setdiff(
  es_factor_links$link_type,
  c("model_input", "related")
)

if (length(invalid_es) > 0) {
  stop("Invalid es_id: ", paste(invalid_es, collapse = ", "))
}
if (length(invalid_factors) > 0) {
  stop("Invalid factor_id: ", paste(invalid_factors, collapse = ", "))
}
if (length(invalid_link_types) > 0) {
  stop(
    "Invalid link_type (must be 'model_input' or 'related'): ",
    paste(invalid_link_types, collapse = ", ")
  )
}

cat("✓ Valid. Summary:\n\n")
es_factor_links |>
  count(es_id, link_type) |>
  pivot_wider(names_from = link_type, values_from = n, values_fill = 0) |>
  print()
