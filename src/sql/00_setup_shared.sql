CREATE SCHEMA IF NOT EXISTS practice_cat_stag.esg_raw     
  COMMENT 'Shared landing area for raw files (all environments)';

CREATE VOLUME IF NOT EXISTS practice_cat_stag.esg_raw.landing    
  COMMENT 'Raw files from the EPA API, Excel downloads and Lambda';