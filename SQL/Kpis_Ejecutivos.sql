-- OBJETIVO: Consolidar los principales indicadores comerciales y operativos por hotel.
-- MÉTODO: Agrupar reservas por establecimiento y calcular estados, tasas, tarifas, duración e ingresos estimados.

SELECT
    hotel,

    COUNT(*) AS reservas_totales,

    SUM(CASE WHEN reservation_status = 'Check-Out' THEN 1 ELSE 0 END)
        AS estadias_completadas,

    SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END)
        AS reservas_canceladas,

    SUM(CASE WHEN reservation_status = 'No-Show' THEN 1 ELSE 0 END)
        AS no_shows,

    ROUND(
        100.0 * SUM(CASE WHEN reservation_status = 'Canceled' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS tasa_cancelacion,

    ROUND(
        100.0 * SUM(CASE WHEN reservation_status = 'No-Show' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS tasa_no_show,

    COUNT(
        CASE WHEN reservation_status = 'Check-Out' AND adr >= 0 THEN 1 END
    ) AS estadias_validas_para_ingresos,

    ROUND(
        AVG(CASE WHEN reservation_status = 'Check-Out' AND adr >= 0 THEN adr END),
        2
    ) AS adr_promedio,

    ROUND(
        AVG(
            CASE
                WHEN reservation_status = 'Check-Out' AND adr >= 0
                THEN CAST(stays_in_week_nights + stays_in_weekend_nights AS FLOAT)
            END
        ), 2
    ) AS promedio_noches,

    SUM(
        CASE
            WHEN reservation_status = 'Check-Out' AND adr >= 0
            THEN stays_in_week_nights + stays_in_weekend_nights
            ELSE 0
        END
    ) AS noches_totales,

    ROUND(
        SUM(
            CASE
                WHEN reservation_status = 'Check-Out' AND adr >= 0
                THEN adr * (stays_in_week_nights + stays_in_weekend_nights)
                ELSE 0
            END
        ), 2
    ) AS ingresos_estimados,

    ROUND(
        SUM(
            CASE
                WHEN reservation_status = 'Check-Out' AND adr >= 0
                THEN adr * (stays_in_week_nights + stays_in_weekend_nights)
                ELSE 0
            END
        )
        / NULLIF(
            SUM(
                CASE
                    WHEN reservation_status = 'Check-Out' AND adr >= 0
                    THEN stays_in_week_nights + stays_in_weekend_nights
                    ELSE 0
                END
            ), 0
        ), 2
    ) AS ingreso_estimado_por_noche

FROM dbo.hotel_bookings_raw
GROUP BY hotel
ORDER BY hotel;
