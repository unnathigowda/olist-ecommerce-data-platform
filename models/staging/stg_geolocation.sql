SELECT
    TRIM(BOTH FROM geolocation_zip_code_prefix) AS geolocation_zip_code_prefix,
    geolocation_lat,
    geolocation_lng,
    LOWER(TRIM(BOTH FROM geolocation_city)) AS geolocation_city,
    UPPER(TRIM(BOTH FROM geolocation_state)) AS geolocation_state
FROM {{ source('olist_raw', 'raw_geolocation_fixed') }}