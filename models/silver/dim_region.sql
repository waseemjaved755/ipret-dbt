-- Sub-dimension region (from the seed, through stg_departement)
select
    row_number() over (order by cd_region) as id_dim_region,
    cd_region,
    lb_region
from (
    select distinct cd_region, lb_region
    from {{ ref('stg_departement') }}
)
