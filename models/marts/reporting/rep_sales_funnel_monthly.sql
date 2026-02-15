with events as (

    select *
    from {{ ref('int_pipedrive__funnel_events') }}

),

monthly as (

    select
        date_trunc('month', entered_at)::date as month,
        'deals_entered_funnel_step' as kpi_name,
        funnel_step,
        count(distinct deal_id) as deals_count
    from events
    group by 1,2,3

)

select *
from monthly
order by month, funnel_step