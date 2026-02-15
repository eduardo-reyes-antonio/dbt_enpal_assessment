with stage_changes as (

    select
        deal_id,
        stage_id_new_value as stage_id,
        change_time as entered_at
    from {{ ref('stg_pipedrive__deal_changes') }}
    where changed_field_key = 'stage_id'
      and stage_id_new_value is not null

),

first_stage_entry as (

    select
        deal_id,
        stage_id,
        min(entered_at) as entered_at
    from stage_changes
    group by 1,2

)

select * from first_stage_entry