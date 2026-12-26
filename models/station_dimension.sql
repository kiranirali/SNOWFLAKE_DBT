WITH BIKE AS (
    select start_station_id as STATION_ID,
    start_station_name as STATION_NAME,
    start_lat as STATION_LAT,
    start_lng as STATION_LNG
    from {{ source('demo', 'bike') }}
    WHERE started_at != 'started_at'
)

select *
from BIKE