-- Sub-dimension type_pret: surrogate key + business code + label (full reload each run)
select
    row_number() over (order by cd_type_pret) as id_dim_type_pret,
    cd_type_pret,
    lb_type_pret
from {{ ref('stg_type_pret') }}
