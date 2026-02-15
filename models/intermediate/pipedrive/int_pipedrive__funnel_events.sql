with map as (
    select
        event_type,
        event_key,
        funnel_step,
        funnel_step_order
    from {{ ref('pipedrive_funnel_step_map') }}
),

stage_events as (
    select
        se.deal_id,
        se.entered_at,
        'stage' as event_type,
        cast(se.stage_id as text) as event_key
    from {{ ref('int_pipedrive__stage_entries') }} se
),

call_events as (
    select
        ce.deal_id,
        ce.entered_at,
        'activity' as event_type,
        ce.activity_type_code as event_key
    from {{ ref('int_pipedrive__call_entries') }} ce
),

unioned as (
    select * from stage_events
    union all
    select * from call_events
),

final as (
    select
        u.deal_id,
        u.entered_at,
        m.funnel_step,
        m.funnel_step_order
    from unioned u
    join map m
      on u.event_type = m.event_type
     and u.event_key  = m.event_key
)

select *
from final