{{
  config(
    materialized='table'
  )
}}

with campaigns as (
    select * from {{ ref('stg_campaigns') }}
),

conversions as (
    select * from {{ ref('stg_conversions') }}
),

aggregated as (
    select
        c.campaign_id,
        c.campaign_name,
        c.platform,
        c.budget,
        count(distinct conv.conversion_id) as total_conversions,
        sum(conv.conversion_value) as total_revenue,
        round(sum(conv.conversion_value) / nullif(c.budget, 0), 2) as roi,
        round(c.budget / nullif(count(distinct conv.conversion_id), 0), 2) as cost_per_conversion
    from campaigns c
    left join conversions conv on c.campaign_id = conv.campaign_id
    where c.status = 'active'
    group by 1, 2, 3, 4
)

select * from aggregated
