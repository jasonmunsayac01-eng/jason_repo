-- Silver Layer: Apply CDC to loan data with data quality expectations
CREATE OR REFRESH STREAMING TABLE silver_loan_data (
  CONSTRAINT valid_activity_year EXPECT (activity_year BETWEEN 2016 AND 2026) ON VIOLATION DROP ROW,
  CONSTRAINT valid_lei EXPECT (lei IS NOT NULL) ON VIOLATION DROP ROW
)
COMMENT "Cleaned loan data with CDC applied and quality checks";

CREATE FLOW loan_cdc_flow AS AUTO CDC INTO silver_loan_data
FROM STREAM(bronze_loan_data)
KEYS (lei, activity_year, census_tract)
SEQUENCE BY activity_year;