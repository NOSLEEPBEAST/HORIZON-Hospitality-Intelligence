-- OBJETIVO: Contar la cantidad de reservas registradas para cada hotel.
-- MÉTODO: Agrupar los registros por hotel y calcular el total de cada grupo.

SELECT hotel,
COUNT (*) AS total_reservas
FROM dbo.hotel_bookings_raw
GROUP BY hotel;

-- OBJETIVO: Identificar la cantidad de reservas registradas por año.
-- MÉTODO: Agrupar los registros según el año de llegada y contar las reservas.

SELECT arrival_date_year, 
COUNT (*) AS total_reservas
FROM dbo.hotel_bookings_raw
GROUP BY arrival_date_year
ORDER BY arrival_date_year;

-- OBJETIVO: Identificar la cantidad de reservas según el mes de llegada.
-- MÉTODO: Agrupar los registros por nombre de mes y contar las reservas.

SELECT arrival_date_month,
COUNT(*) AS total_reservas
FROM dbo.hotel_bookings_raw
GROUP BY arrival_date_month;

-- OBJETIVO: Comparar el volumen de reservas de cada hotel por año.
-- MÉTODO: Agrupar los registros por hotel y año de llegada.

SELECT
    hotel,
    arrival_date_year,
    COUNT(*) AS total_reservas
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    arrival_date_year
ORDER BY
    arrival_date_year,
    hotel;

-- OBJETIVO: Identificar cuántas reservas fueron canceladas y cuántas no.
-- MÉTODO: Agrupar los registros según el indicador de cancelación.

SELECT
    is_canceled,
    COUNT(*) AS total_reservas
FROM dbo.hotel_bookings_raw
GROUP BY is_canceled
ORDER BY is_canceled;

-- OBJETIVO: Comparar la cantidad de reservas canceladas y no canceladas por hotel.
-- MÉTODO: Agrupar los registros por hotel y estado de cancelación.

SELECT
    hotel,
    is_canceled,
    COUNT(*) AS total_reservas
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    is_canceled
ORDER BY
    hotel,
    is_canceled;

-- OBJETIVO: Calcular la tasa de cancelación de cada hotel.
-- MÉTODO: Dividir las reservas canceladas por el total de reservas de cada hotel.

SELECT
    hotel,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
GROUP BY hotel;

-- OBJETIVO: Comparar las reservas canceladas y no canceladas según el canal de distribución.
-- MÉTODO: Agrupar los registros por canal y estado de cancelación.

SELECT
    distribution_channel,
    is_canceled,
    COUNT(*) AS total_reservas
FROM dbo.hotel_bookings_raw
GROUP BY
    distribution_channel,
    is_canceled
ORDER BY
    distribution_channel,
    is_canceled;

-- OBJETIVO: Calcular la tasa de cancelación para cada canal de distribución.
-- MÉTODO: Dividir las reservas canceladas por el total de reservas de cada canal.

SELECT
    distribution_channel,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
GROUP BY distribution_channel
ORDER BY tasa_cancelacion DESC;

-- OBJETIVO: Comparar las tasas de cancelación por canal de distribución y hotel.
-- MÉTODO: Agrupar las reservas por establecimiento y canal, calculando el total y las cancelaciones.

SELECT
    hotel,
    distribution_channel,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    distribution_channel
ORDER BY
    hotel,
    tasa_cancelacion DESC;

-- OBJETIVO: Obtener las medidas estadísticas generales de anticipación de las reservas.
-- MÉTODO: Calcular el mínimo, máximo y promedio de días entre reserva y llegada.

SELECT
    MIN(lead_time) AS minimo_dias,
    MAX(lead_time) AS maximo_dias,
    AVG(CAST(lead_time AS DECIMAL(10,2))) AS promedio_dias
FROM dbo.hotel_bookings_raw;

-- OBJETIVO: Calcular la mediana de anticipación de las reservas.
-- MÉTODO: Ordenar los valores de lead_time y obtener el percentil 50.

SELECT DISTINCT
    PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY lead_time)
        OVER () AS mediana_dias
FROM dbo.hotel_bookings_raw;

-- OBJETIVO: Comparar las tasas de cancelación según la anticipación de las reservas.
-- MÉTODO: Clasificar lead_time en intervalos y calcular las cancelaciones de cada grupo.

SELECT
    CASE
        WHEN lead_time <= 7 THEN '01. 0-7 dias'
        WHEN lead_time <= 30 THEN '02. 8-30 dias'
        WHEN lead_time <= 90 THEN '03. 31-90 dias'
        WHEN lead_time <= 180 THEN '04. 91-180 dias'
        WHEN lead_time <= 365 THEN '05. 181-365 dias'
        ELSE '06. Mas de 365 dias'
    END AS intervalo_anticipacion,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
GROUP BY
    CASE
        WHEN lead_time <= 7 THEN '01. 0-7 dias'
        WHEN lead_time <= 30 THEN '02. 8-30 dias'
        WHEN lead_time <= 90 THEN '03. 31-90 dias'
        WHEN lead_time <= 180 THEN '04. 91-180 dias'
        WHEN lead_time <= 365 THEN '05. 181-365 dias'
        ELSE '06. Mas de 365 dias'
    END
ORDER BY intervalo_anticipacion;

-- OBJETIVO: Comparar las tasas de cancelación según anticipación y establecimiento.
-- MÉTODO: Clasificar lead_time en intervalos y calcular las cancelaciones por hotel.

SELECT
    hotel,
    CASE
        WHEN lead_time <= 7 THEN '01. 0-7 dias'
        WHEN lead_time <= 30 THEN '02. 8-30 dias'
        WHEN lead_time <= 90 THEN '03. 31-90 dias'
        WHEN lead_time <= 180 THEN '04. 91-180 dias'
        WHEN lead_time <= 365 THEN '05. 181-365 dias'
        ELSE '06. Mas de 365 dias'
    END AS intervalo_anticipacion,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    CASE
        WHEN lead_time <= 7 THEN '01. 0-7 dias'
        WHEN lead_time <= 30 THEN '02. 8-30 dias'
        WHEN lead_time <= 90 THEN '03. 31-90 dias'
        WHEN lead_time <= 180 THEN '04. 91-180 dias'
        WHEN lead_time <= 365 THEN '05. 181-365 dias'
        ELSE '06. Mas de 365 dias'
    END
ORDER BY
    hotel,
    intervalo_anticipacion;

    -- OBJETIVO: Analizar la relación entre el tipo de depósito y las cancelaciones.
-- MÉTODO: Agrupar las reservas por tipo de depósito y calcular su tasa de cancelación.

SELECT
    deposit_type,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
GROUP BY deposit_type
ORDER BY tasa_cancelacion DESC;

-- OBJETIVO: Comparar las tasas de cancelación por tipo de depósito y establecimiento.
-- MÉTODO: Agrupar las reservas por hotel y tipo de depósito, calculando sus cancelaciones.

SELECT
    hotel,
    deposit_type,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    deposit_type
ORDER BY
    hotel,
    tasa_cancelacion DESC;

-- OBJETIVO: Examinar el estado final de las reservas según su tipo de depósito.
-- MÉTODO: Agrupar los registros por tipo de depósito y estado de la reserva.

SELECT
    deposit_type,
    reservation_status,
    COUNT(*) AS total_reservas
FROM dbo.hotel_bookings_raw
GROUP BY
    deposit_type,
    reservation_status
ORDER BY
    deposit_type,
    reservation_status;

-- OBJETIVO: Calcular la distribución porcentual de los estados finales por tipo de depósito.
-- MÉTODO: Contar cada estado y calcular su participación sobre el total de reservas de cada categoría.

SELECT
    deposit_type,
    reservation_status,
    COUNT(*) AS total_reservas,
    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (PARTITION BY deposit_type)
        AS DECIMAL(5,2)
    ) AS porcentaje
FROM dbo.hotel_bookings_raw
GROUP BY
    deposit_type,
    reservation_status
ORDER BY
    deposit_type,
    reservation_status;

-- OBJETIVO: Identificar los segmentos de mercado presentes en el dataset.
-- MÉTODO: Agrupar las reservas por segmento y contar los registros de cada categoría.

SELECT
    market_segment,
    COUNT(*) AS total_reservas
FROM dbo.hotel_bookings_raw
GROUP BY market_segment
ORDER BY total_reservas DESC;

-- OBJETIVO: Comparar el volumen y la tasa de cancelación por segmento de mercado.
-- MÉTODO: Agrupar por segmento y contar las reservas con estado final 'Canceled'.

SELECT
    market_segment,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
GROUP BY market_segment
ORDER BY tasa_cancelacion DESC;

-- OBJETIVO: Comparar la tasa de cancelación por segmento de mercado y hotel.
-- MÉTODO: Agrupar por establecimiento y segmento, contando las reservas con estado final 'Canceled'.

SELECT
    hotel,
    market_segment,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    market_segment
ORDER BY
    hotel,
    tasa_cancelacion DESC;

-- OBJETIVO: Distinguir cancelaciones y No-Shows según el segmento y el hotel.
-- MÉTODO: Contar cada estado final de reserva mediante agrupación por hotel y segmento.

SELECT
    hotel,
    market_segment,
    reservation_status,
    COUNT(*) AS total_reservas
FROM dbo.hotel_bookings_raw
WHERE market_segment IN ('Groups', 'Online TA', 'Offline TA/TO', 'Direct')
GROUP BY
    hotel,
    market_segment,
    reservation_status
ORDER BY
    hotel,
    market_segment,
    total_reservas DESC;

-- OBJETIVO: Analizar la relación entre anticipación de reserva y cancelaciones por segmento y hotel.
-- MÉTODO: Clasificar lead_time en intervalos y calcular la tasa de cancelación efectiva.

SELECT
    hotel,
    market_segment,
    CASE
        WHEN lead_time <= 7 THEN '00-07 días'
        WHEN lead_time <= 30 THEN '08-30 días'
        WHEN lead_time <= 90 THEN '31-90 días'
        WHEN lead_time <= 180 THEN '91-180 días'
        WHEN lead_time <= 365 THEN '181-365 días'
        ELSE 'Más de 365 días'
    END AS intervalo_anticipacion,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
WHERE market_segment IN ('Groups', 'Offline TA/TO', 'Online TA')
GROUP BY
    hotel,
    market_segment,
    CASE
        WHEN lead_time <= 7 THEN '00-07 días'
        WHEN lead_time <= 30 THEN '08-30 días'
        WHEN lead_time <= 90 THEN '31-90 días'
        WHEN lead_time <= 180 THEN '91-180 días'
        WHEN lead_time <= 365 THEN '181-365 días'
        ELSE 'Más de 365 días'
    END
ORDER BY
    hotel,
    market_segment,
    MIN(lead_time);

-- OBJETIVO: Comparar los estados finales de las reservas según el tipo de depósito, segmento y hotel.
-- MÉTODO: Agrupar las reservas y calcular la proporción de cancelaciones efectivas sobre el total.

SELECT
    hotel,
    market_segment,
    deposit_type,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS reservas_canceladas,
    CAST(
        SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) * 100.0
        / COUNT(*) AS DECIMAL(5,2)
    ) AS tasa_cancelacion
FROM dbo.hotel_bookings_raw
WHERE market_segment IN ('Groups', 'Offline TA/TO', 'Online TA')
GROUP BY
    hotel,
    market_segment,
    deposit_type
ORDER BY
    hotel,
    market_segment,
    total_reservas DESC;

-- OBJETIVO: Examinar los estados finales de las reservas según el tipo de depósito.
-- MÉTODO: Agrupar por hotel, segmento y depósito para distinguir cancelaciones, No-Shows y estadías completadas.

SELECT
    hotel,
    market_segment,
    deposit_type,
    reservation_status,
    COUNT(*) AS total_reservas
FROM dbo.hotel_bookings_raw
WHERE deposit_type = 'Non Refund'
  AND market_segment IN ('Groups', 'Offline TA/TO', 'Online TA')
GROUP BY
    hotel,
    market_segment,
    deposit_type,
    reservation_status
ORDER BY
    hotel,
    market_segment,
    total_reservas DESC;