-- Please edit the sample below

CREATE OR REFRESH STREAMING TABLE bronze_transmittal_sheet (
  activity_year INT,
  calendar_quarter INT,
  lei STRING,
  tax_id STRING,
  agency_code INT,
  respondent_name STRING,
  respondent_state STRING,
  respondent_city STRING,
  respondent_zip_code STRING,
  lar_count INT,
  _rescued_data STRING
)
COMMENT "Raw transmittal sheet data ingested from CSV files"
AS SELECT * FROM STREAM(read_files(
  '/Volumes/de_serverless/de/raw_data/transmital_sheet_csv/',
  format => 'csv',
  header => true,
  mode => 'DROPMALFORMED'
));
