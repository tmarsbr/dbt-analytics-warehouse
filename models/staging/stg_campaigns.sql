{{
  config(
    materialized='view'
  )
}}

with source as (
    select * from {{ source('raw', 'campaigns') }}
),

renamed as (
    select
        campaign_id,
        campaign_name,
        platform,
        budget,
        start_date,
        end_date,
        status,
        created_at,
        updated_at
    from source
)

select * from renamed
