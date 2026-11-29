{{ config(alias='dim_calendar') }}

-- Star schema calendar dimension (copy of the silver calendar)
select * from {{ ref('dim_calendar') }}
