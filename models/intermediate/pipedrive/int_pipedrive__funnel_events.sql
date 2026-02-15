with stage_events as (

    select
        se.deal_id,
        se.entered_at,
        case s.stage_id
            when 1 then 'Step 1: Lead Generation'
            when 2 then 'Step 2: Qualified Lead'
            when 3 then 'Step 3: Needs Assessment'
            when 4 then 'Step 4: Proposal/Quote Preparation'
            when 5 then 'Step 5: Negotiation'
            when 6 then 'Step 6: Closing'
            when 7 then 'Step 7: Implementation/Onboarding'
            when 8 then 'Step 8: Follow-up/Customer Success'
            when 9 then 'Step 9: Renewal/Expansion'
        end as funnel_step
    from {{ ref('int_pipedrive__stage_entries') }} se
    join {{ ref('stg_pipedrive__stages') }} s
      on se.stage_id = s.stage_id

),

call_events as (

    select
        deal_id,
        entered_at,
        case activity_type_code
            when 'meeting' then 'Step 2.1: Sales Call 1'
            when 'sc_2'    then 'Step 3.1: Sales Call 2'
        end as funnel_step
    from {{ ref('int_pipedrive__call_entries') }}

),

unioned as (

    select * from stage_events
    union all
    select * from call_events

)

select *
from unioned
where funnel_step is not null