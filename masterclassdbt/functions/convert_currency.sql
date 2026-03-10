CREATE OR REPLACE FUNCTION udf_db.udf_schema.convert_currency(amount FLOAT64, exchange_rate FLOAT64)
RETURNS FLOAT64
AS (
  ROUND(amount * exchange_rate, 2)
);