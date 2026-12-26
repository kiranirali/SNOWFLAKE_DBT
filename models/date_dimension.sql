WITH CTE AS (
    SELECT --STARTED_AT,
    TO_TIMESTAMP(STARTED_AT) AS STARTED_AT,
    DATE(TO_TIMESTAMP(STARTED_AT)) AS DATE_STARTED_AT,
    HOUR(TO_TIMESTAMP(STARTED_AT)) AS HOUR_STARTED_AT,
    {{ day_type('started_at')}} AS DAY_TYPE,
    {{ get_season('started_at') }} AS SEASON,

    {{ function1('started_at') }} AS DATE_STATUS

    FROM {{ source('demo', 'bike') }}
    WHERE STARTED_AT != 'started_at'
)
SELECT * FROM CTE