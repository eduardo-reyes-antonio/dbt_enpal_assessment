with calls as (

    select
        deal_id,
        activity_type_code,
        due_to as entered_at
    from {{ ref('stg_pipedrive__activity') }}
    where is_done = true
      and activity_type_code in ('meeting','sc_2')
      and due_to is not null

),

first_call_entry as (

    select
        deal_id,
        activity_type_code,
        min(entered_at) as entered_at
    from calls
    group by 1,2

)

select * from first_call_entry