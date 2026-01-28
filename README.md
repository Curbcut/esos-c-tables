# ESOS-C Data Schema

Data tables for the Ecosystem Service Observatory System for Canada frontend.

Reference: `ESOS-C_interface-2025-10-17-for_sharing.pdf`

---

## Quick Start

1. Run tables **in order** (each one validates against the previous):

   ```r
   source("R/table1_ecosystem_services.R")
   source("R/table2_factors.R")
   source("R/table3_outputs.R")
   source("R/table4_es_factor_links.R")
   source("R/table5_es_output_links.R")
   source("R/table6_es_interactions.R")
   ```

2. Replace all `TKTK` placeholders with real values

3. Each script creates a CSV in `tables/` and validates it

---

## The 6 Tables

| Table                   | What it defines                                 | PDF reference                 |
| ----------------------- | ----------------------------------------------- | ----------------------------- |
| 1. `ecosystem_services` | The 7 ES bubbles on landing page                | Pages 5-10                    |
| 2. `factors`            | Model inputs (human + biophysical)              | Page 11 (left side)           |
| 3. `outputs`            | Model outputs (supply, demand, realized, gap)   | Page 11 (right side)          |
| 4. `es_factor_links`    | Which factors connect to which ES               | Pages 14, 17-23, 27-38, 45-55 |
| 5. `es_output_links`    | Which outputs connect to which ES + their stage | Pages 14-15, 27, 39-42, 45-47 |
| 6. `es_interactions`    | Direct causal links between ES                  | Pages 7-9                     |

---

## How Tables Link Together

This works like a relational database. Tables 1-3 define **what exists**. Tables 4-6 define **how things connect**.

**Tables 1-3 (entities):**

- `ecosystem_services` — each row is one ES with a unique `id`
- `factors` — each row is one factor with a unique `id`
- `outputs` — each row is one output with a unique `id`

**Tables 4-6 (relationships):**

- `es_factor_links` connects factors to ES using `es_id` (from table 1) and `factor_id` (from table 2)
- `es_output_links` connects outputs to ES using `es_id` (from table 1) and `output_id` (from table 3)
- `es_interactions` connects ES to other ES using `from_es_id` and `to_es_id` (both from table 1)

**Why this matters:** If you rename an `id` in table 1, you must update it everywhere it's referenced in tables 4, 5, and 6. The validation scripts catch these mismatches.

---

## How to Fill In

Each `.R` file has comments explaining every column.

**To avoid typos:** Each validation script prints valid IDs you can copy-paste into the next table.

**Placeholders:** Replace `TKTK` (or `tktk1`, `tktk2`, etc.) with your actual layer IDs.

**ID and raster layer:** Importance of using the `id` in those table to be the same as the raster layer naming that is shared. Current layers in Sprint backend:

- carbon_above
- carbon_below
- carbon_soil
- epf_gap
- epf_natural_habitats
- farmersincome_gap
- farmersincome_natural_habitats
- landcarbon_ca
- landscan_ca
- nature_landcarbon_ca
- poldep_cropproduction_tons_Beans_wgs84
- poldep_cropproduction_tons_Berries
- poldep_cropproduction_tons_Blueberry
- poldep_cropproduction_tons_Borage
- poldep_cropproduction_tons_Camelina
- poldep_cropproduction_tons_Canola_rapeseed
- poldep_cropproduction_tons_Cranberry
- poldep_cropproduction_tons_Fababeans
- poldep_cropproduction_tons_Flaxseed
- poldep_cropproduction_tons_Fruits
- poldep_cropproduction_tons_Mustard
- poldep_cropproduction_tons_Oilseeds
- poldep_cropproduction_tons_Orchards
- poldep_cropproduction_tons_Other berry
- poldep_cropproduction_tons_Other fruits
- poldep_cropproduction_tons_Other pulses
- poldep_cropproduction_tons_Peas
- poldep_cropproduction_tons_Pulses
- poldep_cropproduction_tons_Safflower
- poldep_cropproduction_tons_Soybeans
- poldep_cropproduction_tons_Sunflower
- poldep_cropproduction_tons_Tomatoes
- poldep_cropproduction_tons_Vegetables
- prr_perpixel
- recreation_capacity_std
- runoff_proxy_ca
- water_capacity_std
- water_demand_std
- water_provision_std-001
- wpnp_sum_DFE_mcg
- wpnp_sum_KJ_kJ
- wpnp_sum_RAE_mcg

---

## Folder Structure

```
├── table1_ecosystem_services.R
├── table2_factors.R
├── table3_outputs.R
├── table4_es_factor_links.R
├── table5_es_output_links.R
├── table6_es_interactions.R
├── tables/
│   ├── ecosystem_services.csv
│   ├── factors.csv
│   ├── outputs.csv
│   ├── es_factor_links.csv
│   ├── es_output_links.csv
│   └── es_interactions.csv
└── README.md
```
