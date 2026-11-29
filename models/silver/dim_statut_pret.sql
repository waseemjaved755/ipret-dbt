-- Sub-dimension statut_pret: surrogate key + business code + label (full reload each run)
select
    row_number() over (order by cd_statut_pret) as id_dim_statut_pret,
    cd_statut_pret,
    lb_statut_pret
from {{ ref('stg_statut_pret') }}
