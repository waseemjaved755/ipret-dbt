-- Sub-dimension department -> points to its region (snowflake schema: department -> region)
select
    row_number() over (order by d.cd_departement) as id_dim_departement,
    d.cd_departement,
    d.lb_departement,
    r.id_dim_region
from {{ ref('stg_departement') }} d
left join {{ ref('dim_region') }} r
    on r.cd_region = d.cd_region
