-- OBJETIVO: Obtener estadísticas generales de las tarifas diarias registradas.
-- MÉTODO: Calcular cantidad de registros, valores mínimo y máximo y promedio de ADR.

SELECT
    COUNT(*) AS total_reservas,
    MIN(adr) AS tarifa_minima,
    MAX(adr) AS tarifa_maxima,
    AVG(adr) AS tarifa_promedio
FROM dbo.hotel_bookings_raw;

-- OBJETIVO: Calcular la mediana de las tarifas diarias registradas.
-- MÉTODO: Ordenar los valores de ADR y obtener el percentil 50 mediante una función de ventana.

SELECT DISTINCT
    PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY adr)
        OVER () AS tarifa_mediana
FROM dbo.hotel_bookings_raw;

-- OBJETIVO: Comparar las tarifas diarias entre City Hotel y Resort Hotel.
-- MÉTODO: Agrupar por hotel y calcular mínimo, máximo, promedio y cantidad de reservas.

SELECT
    hotel,
    COUNT(*) AS total_reservas,
    MIN(adr) AS tarifa_minima,
    MAX(adr) AS tarifa_maxima,
    AVG(adr) AS tarifa_promedio
FROM dbo.hotel_bookings_raw
GROUP BY hotel
ORDER BY tarifa_promedio DESC;

-- OBJETIVO: Comparar la tarifa diaria mediana entre los dos hoteles.
-- MÉTODO: Calcular el percentil 50 de ADR mediante una función de ventana por establecimiento.

SELECT DISTINCT
    hotel,
    PERCENTILE_CONT(0.5)
        WITHIN GROUP (ORDER BY adr)
        OVER (PARTITION BY hotel) AS tarifa_mediana
FROM dbo.hotel_bookings_raw;

-- OBJETIVO: Comparar las tarifas diarias promedio según el segmento de mercado y el hotel.
-- MÉTODO: Agrupar por establecimiento y segmento, calculando el ADR promedio y el volumen de reservas.

SELECT
    hotel,
    market_segment,
    COUNT(*) AS total_reservas,
    AVG(adr) AS tarifa_promedio
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    market_segment
ORDER BY
    hotel,
    tarifa_promedio DESC;

-- OBJETIVO: Analizar la duración de las estadías en ambos hoteles.
-- MÉTODO: Sumar noches de semana y fin de semana y calcular mínimo, máximo y promedio.

SELECT
    hotel,
    COUNT(*) AS total_reservas,
    MIN(stays_in_week_nights + stays_in_weekend_nights) AS noches_minimas,
    MAX(stays_in_week_nights + stays_in_weekend_nights) AS noches_maximas,
    AVG(CAST(stays_in_week_nights + stays_in_weekend_nights AS FLOAT)) AS promedio_noches
FROM dbo.hotel_bookings_raw
GROUP BY hotel
ORDER BY promedio_noches DESC;

-- OBJETIVO: Comparar la duración promedio de las estadías según hotel y segmento de mercado.
-- MÉTODO: Sumar las noches de semana y fin de semana y agrupar por establecimiento y segmento.

SELECT
    hotel,
    market_segment,
    COUNT(*) AS total_reservas,
    AVG(CAST(stays_in_week_nights + stays_in_weekend_nights AS FLOAT)) AS promedio_noches
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    market_segment
ORDER BY
    hotel,
    promedio_noches DESC;

-- OBJETIVO: Comparar las tarifas diarias según la duración de las estadías.
-- MÉTODO: Clasificar las reservas por cantidad de noches y calcular el ADR promedio de cada grupo.

SELECT
    hotel,
    CASE
        WHEN stays_in_week_nights + stays_in_weekend_nights = 0 THEN '0 noches'
        WHEN stays_in_week_nights + stays_in_weekend_nights BETWEEN 1 AND 2 THEN '1-2 noches'
        WHEN stays_in_week_nights + stays_in_weekend_nights BETWEEN 3 AND 5 THEN '3-5 noches'
        WHEN stays_in_week_nights + stays_in_weekend_nights BETWEEN 6 AND 10 THEN '6-10 noches'
        ELSE 'Más de 10 noches'
    END AS intervalo_estadia,
    COUNT(*) AS total_reservas,
    AVG(adr) AS tarifa_promedio
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    CASE
        WHEN stays_in_week_nights + stays_in_weekend_nights = 0 THEN '0 noches'
        WHEN stays_in_week_nights + stays_in_weekend_nights BETWEEN 1 AND 2 THEN '1-2 noches'
        WHEN stays_in_week_nights + stays_in_weekend_nights BETWEEN 3 AND 5 THEN '3-5 noches'
        WHEN stays_in_week_nights + stays_in_weekend_nights BETWEEN 6 AND 10 THEN '6-10 noches'
        ELSE 'Más de 10 noches'
    END
ORDER BY
    hotel,
    MIN(stays_in_week_nights + stays_in_weekend_nights);

-- OBJETIVO: Estimar el valor de las estadías completadas por hotel y segmento de mercado.
-- MÉTODO: Multiplicar ADR por noches reservadas y calcular el importe promedio por reserva.

SELECT
    hotel,
    market_segment,
    COUNT(*) AS estadias_completadas,
    AVG(
        adr * (stays_in_week_nights + stays_in_weekend_nights)
    ) AS importe_promedio_estimado,
    SUM(
        adr * (stays_in_week_nights + stays_in_weekend_nights)
    ) AS importe_total_estimado
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
  AND adr >= 0
GROUP BY
    hotel,
    market_segment
ORDER BY
    hotel,
    importe_total_estimado DESC;

-- OBJETIVO: Analizar la evolución temporal del valor estimado de las estadías completadas.
-- MÉTODO: Agrupar por hotel, año y mes de llegada, sumando ADR por noches reservadas.

SELECT
    hotel,
    arrival_date_year,
    arrival_date_month,
    COUNT(*) AS estadias_completadas,
    SUM(
        adr * (stays_in_week_nights + stays_in_weekend_nights)
    ) AS importe_total_estimado
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
  AND adr >= 0
GROUP BY
    hotel,
    arrival_date_year,
    arrival_date_month
ORDER BY
    hotel,
    arrival_date_year,
    CASE arrival_date_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;

-- OBJETIVO: Identificar qué factores explican las variaciones mensuales del valor estimado.
-- MÉTODO: Comparar cantidad de estadías, ADR promedio, duración promedio e importe promedio por estadía.

SELECT
    hotel,
    arrival_date_year,
    arrival_date_month,
    COUNT(*) AS estadias_completadas,
    AVG(adr) AS adr_promedio,
    AVG(CAST(
        stays_in_week_nights + stays_in_weekend_nights AS FLOAT
    )) AS noches_promedio,
    AVG(
        adr * (stays_in_week_nights + stays_in_weekend_nights)
    ) AS importe_promedio_estimado,
    SUM(
        adr * (stays_in_week_nights + stays_in_weekend_nights)
    ) AS importe_total_estimado
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
  AND adr >= 0
GROUP BY
    hotel,
    arrival_date_year,
    arrival_date_month
ORDER BY
    hotel,
    arrival_date_year,
    CASE arrival_date_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;

-- OBJETIVO: Identificar tarifas diarias excepcionalmente altas en estadías completadas.
-- MÉTODO: Mostrar las 20 reservas con mayor ADR junto con su duración y valor estimado.

SELECT TOP (20)
    hotel,
    arrival_date_year,
    arrival_date_month,
    market_segment,
    reservation_status,
    adr,
    stays_in_week_nights + stays_in_weekend_nights AS total_noches,
    adr * (stays_in_week_nights + stays_in_weekend_nights) AS importe_estimado
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
ORDER BY adr DESC;

-- OBJETIVO: Identificar los segmentos con mayor volumen y comparar su duración promedio.
-- MÉTODO: Agrupar por hotel y segmento, ordenar por cantidad de reservas y limitar los resultados.

SELECT TOP 10
    hotel,
    market_segment,
    COUNT(*) AS total_reservas,
    ROUND(AVG(CAST(stays_in_week_nights + stays_in_weekend_nights AS FLOAT)), 2) AS promedio_noches
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    market_segment
ORDER BY
    total_reservas DESC;

-- OBJETIVO: Detectar tarifas diarias excepcionalmente altas en reservas completadas.
-- MÉTODO: Filtrar reservas con Check-Out y ordenar por ADR descendente.

SELECT TOP 10
    hotel,
    market_segment,
    reservation_status,
    adr,
    stays_in_week_nights + stays_in_weekend_nights AS total_noches,
    (adr * (stays_in_week_nights + stays_in_weekend_nights)) AS ingreso_estimado
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
ORDER BY adr DESC;

-- OBJETIVO: Investigar tarifas diarias extremas o negativas en el conjunto de reservas.
-- MÉTODO: Mostrar los registros con ADR igual o superior a 1.000 o inferior a cero.

SELECT
    hotel,
    market_segment,
    reservation_status,
    adr,
    stays_in_week_nights + stays_in_weekend_nights AS total_noches,
    is_canceled
FROM dbo.hotel_bookings_raw
WHERE adr >= 1000
   OR adr < 0
ORDER BY adr DESC;

-- OBJETIVO: Estimar los ingresos por alojamiento de las estadías completadas en cada hotel.
-- MÉTODO: Multiplicar ADR por noches de estadía, excluyendo tarifas negativas y agrupando por hotel.

SELECT
    hotel,
    COUNT(*) AS estadias_completadas,
    ROUND(SUM(adr * (stays_in_week_nights + stays_in_weekend_nights)), 2) AS ingresos_estimados,
    ROUND(AVG(adr * (stays_in_week_nights + stays_in_weekend_nights)), 2) AS ingreso_promedio_por_estadia
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
  AND adr >= 0
GROUP BY hotel
ORDER BY ingresos_estimados DESC;

-- OBJETIVO: Identificar los segmentos comerciales que más ingresos estimados generan.
-- MÉTODO: Calcular ingresos por estadía completada y agrupar por hotel y segmento.

SELECT
    hotel,
    market_segment,
    COUNT(*) AS estadias_completadas,
    ROUND(SUM(adr * (stays_in_week_nights + stays_in_weekend_nights)), 2) AS ingresos_estimados,
    ROUND(AVG(adr * (stays_in_week_nights + stays_in_weekend_nights)), 2) AS ingreso_promedio_por_estadia
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
  AND adr >= 0
GROUP BY
    hotel,
    market_segment
ORDER BY
    hotel,
    ingresos_estimados DESC;

-- OBJETIVO: Analizar cómo se distribuyen los ingresos estimados a lo largo del año.
-- MÉTODO: Calcular ingresos por estadías completadas y agrupar por hotel, año y mes de llegada.

SELECT
    hotel,
    arrival_date_year AS anio,
    arrival_date_month AS mes,
    COUNT(*) AS estadias_completadas,
    ROUND(
        SUM(adr * (stays_in_week_nights + stays_in_weekend_nights)),
        2
    ) AS ingresos_estimados
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
  AND adr >= 0
GROUP BY
    hotel,
    arrival_date_year,
    arrival_date_month
ORDER BY
    hotel,
    anio,
    CASE arrival_date_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;

-- OBJETIVO: Comparar el volumen de estadías y su ingreso promedio por mes.
-- MÉTODO: Agrupar estadías completadas por hotel, año y mes, calculando ingresos y promedio por estadía.

SELECT
    hotel,
    arrival_date_year AS anio,
    arrival_date_month AS mes,
    COUNT(*) AS estadias_completadas,
    ROUND(
        SUM(adr * (stays_in_week_nights + stays_in_weekend_nights)), 2
    ) AS ingresos_estimados,
    ROUND(
        AVG(adr * (stays_in_week_nights + stays_in_weekend_nights)), 2
    ) AS ingreso_promedio_por_estadia
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
  AND adr >= 0
GROUP BY
    hotel,
    arrival_date_year,
    arrival_date_month
ORDER BY
    hotel,
    anio,
    CASE arrival_date_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;

-- OBJETIVO: Comparar tarifas diarias y duración de estadías según hotel y temporada.
-- MÉTODO: Agrupar estadías completadas por hotel, año y mes, calculando ADR y noches promedio.

SELECT
    hotel,
    arrival_date_year AS anio,
    arrival_date_month AS mes,
    COUNT(*) AS estadias_completadas,
    ROUND(AVG(adr), 2) AS adr_promedio,
    ROUND(
        AVG(CAST(stays_in_week_nights + stays_in_weekend_nights AS FLOAT)), 2
    ) AS promedio_noches
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
  AND adr >= 0
GROUP BY
    hotel,
    arrival_date_year,
    arrival_date_month
ORDER BY
    hotel,
    anio,
    CASE arrival_date_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;

-- OBJETIVO: Comparar los ingresos estimados por noche entre ambos hoteles.
-- MÉTODO: Dividir los ingresos estimados de estadías completadas por el total de noches correspondientes.

SELECT
    hotel,
    COUNT(*) AS estadias_completadas,
    SUM(stays_in_week_nights + stays_in_weekend_nights) AS noches_totales,
    ROUND(
        SUM(adr * (stays_in_week_nights + stays_in_weekend_nights)), 2
    ) AS ingresos_estimados,
    ROUND(
        SUM(adr * (stays_in_week_nights + stays_in_weekend_nights))
        / NULLIF(SUM(stays_in_week_nights + stays_in_weekend_nights), 0), 2
    ) AS ingreso_estimado_por_noche
FROM dbo.hotel_bookings_raw
WHERE reservation_status = 'Check-Out'
  AND adr >= 0
GROUP BY hotel
ORDER BY ingreso_estimado_por_noche DESC;

-- OBJETIVO: Comparar la proporción de reservas completadas según hotel y mes de llegada.
-- MÉTODO: Calcular la participación de Check-Out sobre el total de reservas de cada período.

SELECT
    hotel,
    arrival_date_year AS anio,
    arrival_date_month AS mes,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Check-Out' THEN 1 ELSE 0 END) AS estadias_completadas,
    ROUND(
        100.0 * SUM(CASE WHEN reservation_status = 'Check-Out' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS tasa_estadias_completadas
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    arrival_date_year,
    arrival_date_month
ORDER BY
    hotel,
    anio,
    CASE arrival_date_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;

-- OBJETIVO: Identificar cómo se distribuyen los estados finales de las reservas por período.
-- MÉTODO: Contar cada estado de reserva y calcular su porcentaje sobre el total mensual.

SELECT
    hotel,
    arrival_date_year AS anio,
    arrival_date_month AS mes,
    COUNT(*) AS total_reservas,
    SUM(CASE WHEN reservation_status = 'Check-Out' THEN 1 ELSE 0 END) AS check_out,
    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END) AS canceled,
    SUM(CASE WHEN reservation_status = 'No-Show' THEN 1 ELSE 0 END) AS no_show,
    ROUND(
        100.0 * SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS tasa_cancelacion,
    ROUND(
        100.0 * SUM(CASE WHEN reservation_status = 'No-Show' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS tasa_no_show
FROM dbo.hotel_bookings_raw
GROUP BY
    hotel,
    arrival_date_year,
    arrival_date_month
ORDER BY
    hotel,
    anio,
    CASE arrival_date_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;