-- Silver Layer: Apply CDC to MSADA data with data quality expectations
CREATE OR REFRESH STREAMING TABLE silver_msada 
(
  CONSTRAINT valid_msa_md EXPECT (msa_md IS NOT NULL) ON VIOLATION DROP ROW
)
COMMENT "Cleaned MSADA data with CDC applied and quality checks";

CREATE FLOW msada_cdc_flow AS AUTO CDC INTO silver_msada
FROM STREAM(bronze_msada_de)
KEYS (msa_md)
SEQUENCE BY msa_md;
