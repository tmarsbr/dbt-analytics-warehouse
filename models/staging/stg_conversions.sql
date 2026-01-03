{{
  config(
    materialized='view'
  )
}}

with source as (
    select * from {{ source('raw', 'conversions') }}
),

renamed as (
    select
        conversion_id,
        campaign_id,
        customer_id,
        conversion_date,
        conversion_value,
        conversion_type,
        created_at
    from source
)

select * from renamed
