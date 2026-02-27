-- Gold Layer: Join loan data with transmittal sheet and MSADA data
-- Using Materialized View for batch processing of CDC-cleaned silver tables
CREATE OR REFRESH MATERIALIZED VIEW gold_loan_trsheet_msa_join
COMMENT "Gold layer: Loan data joined with transmittal sheet and MSADA"
CLUSTER BY (activity_year, state_code)
AS
SELECT 
  l.*, 
  t.calendar_quarter, t.tax_id, t.agency_code, t.respondent_name, 
  t.respondent_state, t.respondent_city, t.respondent_zip_code, t.lar_count,
  msada.msa_md_name, msada.state
FROM silver_loan_data l
INNER JOIN silver_transmittal t ON l.lei = t.lei AND l.activity_year = t.activity_year
LEFT JOIN silver_msada msada ON l.derived_msa_md = msada.msa_md;
