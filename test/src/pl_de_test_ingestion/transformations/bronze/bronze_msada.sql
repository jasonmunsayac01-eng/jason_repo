-- Please edit the sample below

CREATE OR REFRESH STREAMING TABLE bronze_msada_de (
  msa_md INT,
  msa_md_name STRING,
  state STRING,
  _rescued_data STRING
)
COMMENT "Raw MSADA data ingested from CSV files"
AS SELECT * FROM STREAM(read_files(
  '/Volumes/de_serverless/de/raw_data/MSADA_csv/',
  format => 'csv',
  header => true,
  mode => 'DROPMALFORMED'
));
