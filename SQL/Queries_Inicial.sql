-- OBJETIVO: Realizar la exploración inicial y las verificaciones
-- de calidad de los datos del proyecto HORIZON.

-- 1. Crear y seleccionar la base de datos

IF DB_ID('HORIZON') IS NULL
    CREATE DATABASE HORIZON;
GO

USE HORIZON;
GO

SELECT DB_NAME() AS BaseDeDatosActual;


-- 2. Exploración general y valores nulos

SELECT
    COUNT(*) AS total_registros,

    COUNT(*) - COUNT(children) AS children_nulls,
    COUNT(*) - COUNT(country) AS country_nulls,
    COUNT(*) - COUNT(agent) AS agent_nulls,
    COUNT(*) - COUNT(company) AS company_nulls,
    COUNT(*) - COUNT(adr) AS adr_nulls,

    MIN(adr) AS adr_minimo,
    MAX(adr) AS adr_maximo
FROM dbo.hotel_bookings_raw;


-- 3. Identificar registros con ADR nulo

SELECT *
FROM dbo.hotel_bookings_raw
WHERE adr IS NULL;


-- 4. Verificar el tipo de dato de ADR

SELECT
    COLUMN_NAME,
    DATA_TYPE,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'hotel_bookings_raw'
  AND COLUMN_NAME = 'adr';


-- 5. Identificar el registro con ADR nulo
-- que requiere recuperar el valor original.

SELECT *
FROM dbo.hotel_bookings_raw
WHERE hotel = 'Resort Hotel'
  AND is_canceled = 0
  AND lead_time = 195
  AND arrival_date_year = 2017
  AND arrival_date_month = 'March'
  AND arrival_date_day_of_month = 5
  AND country = 'GBR'
  AND adr IS NULL;


-- 6. Recuperar el ADR original (-6.38)
-- Solo si el registro todavía tiene ADR NULL.

IF EXISTS (
    SELECT 1
    FROM dbo.hotel_bookings_raw
    WHERE hotel = 'Resort Hotel'
      AND is_canceled = 0
      AND lead_time = 195
      AND arrival_date_year = 2017
      AND arrival_date_month = 'March'
      AND arrival_date_day_of_month = 5
      AND country = 'GBR'
      AND adr IS NULL
)
BEGIN
    UPDATE dbo.hotel_bookings_raw
    SET adr = -6.38
    WHERE hotel = 'Resort Hotel'
      AND is_canceled = 0
      AND lead_time = 195
      AND arrival_date_year = 2017
      AND arrival_date_month = 'March'
      AND arrival_date_day_of_month = 5
      AND country = 'GBR'
      AND adr IS NULL;

    PRINT 'ADR recuperado.';
END
ELSE
BEGIN
    PRINT 'El ADR ya fue recuperado. No se realizaron modificaciones.';
END;


-- 7. Verificar el resultado de la actualización

SELECT
    COUNT(*) AS total_registros,
    SUM(CASE WHEN adr IS NULL THEN 1 ELSE 0 END) AS adr_nulls
FROM dbo.hotel_bookings_raw;

SELECT *
FROM dbo.hotel_bookings_raw
WHERE hotel = 'Resort Hotel'
  AND is_canceled = 0
  AND lead_time = 195
  AND arrival_date_year = 2017
  AND arrival_date_month = 'March'
  AND arrival_date_day_of_month = 5
  AND country = 'GBR';