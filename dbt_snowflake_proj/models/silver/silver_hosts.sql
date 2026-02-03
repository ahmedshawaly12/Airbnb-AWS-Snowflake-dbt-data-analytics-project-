{{ config(materialized='incremental', unique_key='host_id') }}


SELECT
    host_id,
    REPLACE(host_name, ' ', '_') AS host_name,
    host_since,
    is_superhost,
    response_rate,
    case when response_rate is null then 'no_response'
         when response_rate < 50 then 'low_response'
         when response_rate < 80 then 'medium_response'
         else 'high_response' end as response_rate_tag,
    created_at
FROM {{ ref('bronze_hosts') }}