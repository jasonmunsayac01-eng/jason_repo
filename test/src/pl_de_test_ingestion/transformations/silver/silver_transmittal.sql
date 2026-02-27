CREATE OR REFRESH STREAMING TABLE silver_transmittal
COMMENT "Cleaned transmittal sheet data with CDC applied";

CREATE FLOW transmittal_cdc_flow AS AUTO CDC INTO silver_transmittal
FROM STREAM(bronze_transmittal_sheet)
KEYS (lei, activity_year, calendar_quarter)
SEQUENCE BY activity_year;
