WITH TRIPS AS (
    select RIDE_ID,
    RIDEABLE_TYPE,
    DATE(TO_TIMESTAMP(STARTED_AT)) AS TRIP_DATE,
    start_station_id as START_STATION_ID,
    END_STATION_ID,
    MEMBER_CSUAL as MEMBER_CASUAL,
    TIMESTAMPDIFF(SECOND, TO_TIMESTAMP(STARTED_AT),TO_TIMESTAMP(ENDED_AT)) as TRIP_DURATION_SECONDS
    from {{ source('demo', 'bike') }}
    WHERE started_at != 'started_at'
)

select *
from TRIPS