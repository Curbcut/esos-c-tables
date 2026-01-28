# table6_es_interactions.R
# ==============================================================================
#
# WHAT IS THIS TABLE?
# DIRECT causal interactions between ecosystem services.
# These are shown when users click the lines connecting ES bubbles (PDF pages 7-9).
#
# IMPORTANT: Only DIRECT interactions go here!
# "Shared driver" connections (two ES affected by the same factor, like
# "both driven by vegetation changes" - PDF page 9) are AUTOMATICALLY
# computed from table4_es_factor_links. Do NOT duplicate them here.
#
# COLUMNS:
#
#   from_es_id
#     - The ES that CAUSES the effect
#     - Must match an `id` from table1_ecosystem_services
#
#   to_es_id
#     - The ES that IS AFFECTED
#     - Must match an `id` from table1_ecosystem_services
#
#   explanation
#     - Text shown in the popup when user clicks the connecting line (PDF page 8)
#     - Explain HOW one ES directly affects the other
#
# ==============================================================================
library(tidyverse)

# Load valid IDs from table 1 (prevents typos!)
es_ids <- read_csv("tables/ecosystem_services.csv", show_col_types = FALSE)$id

es_interactions <- tribble(
  ~from_es_id        , ~to_es_id , ~explanation                                                ,

  # Example from PDF page 8:
  # "if freshwater provision changes, flood regulation will be impacted because
  # the capacity of the system to regulate water flow is directly impacted by
  # the amount of water in the system"

  "crop_pollination" , "TKTK2"   , "Water volume directly affects flood regulation capacity."  ,
  "TKTK2"            , "TKTK3"   , "Water quality affects recreational value of water bodies." ,
  "TKTK3"            , "TKTK4"   , "TKTK"                                                      ,

  # TODO: Add other direct interactions as identified
)

write_csv(es_interactions, "tables/es_interactions.csv")
cat("✓ Created es_interactions.csv\n")

# Validate
es_interactions <- read_csv(
  "tables/es_interactions.csv",
  show_col_types = FALSE
)

invalid_from <- setdiff(es_interactions$from_es_id, es_ids)
invalid_to <- setdiff(es_interactions$to_es_id, es_ids)

if (length(invalid_from) > 0) {
  stop("Invalid from_es_id: ", paste(invalid_from, collapse = ", "))
}
if (length(invalid_to) > 0) {
  stop("Invalid to_es_id: ", paste(invalid_to, collapse = ", "))
}

cat("✓ Valid. Direct interactions:\n\n")
es_interactions |>
  mutate(link = paste(from_es_id, "→", to_es_id)) |>
  pull(link) |>
  cat(sep = "\n")
