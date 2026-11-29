-- SCD Type 2 loan dimension, built from the snapshot snap_pret.
-- One row per loan VERSION (a new version when the status or the repayment frequency changes).
-- Descriptive attributes only; the contract figures (amount, rate, duration) are in fact_pret.

select
    row_number() over (order by s.id_pret, s.dbt_valid_from)        as id_dim_pret,
    s.id_pret,
    s.dt_pret,
    tp.id_dim_type_pret,
    sp.id_dim_statut_pret,
    pr.id_dim_periodicite_remboursement,
    s.dbt_valid_from                                                as dt_debut_validite,
    s.dbt_valid_to                                                  as dt_fin_validite,
    s.dbt_valid_to is null                                          as is_current,
    s.dbt_scd_id
from {{ ref('snap_pret') }} s
left join {{ ref('dim_type_pret') }} tp
    on tp.cd_type_pret = s.cd_type_pret
left join {{ ref('dim_statut_pret') }} sp
    on sp.cd_statut_pret = s.cd_statut_pret
left join {{ ref('dim_periodicite_remboursement') }} pr
    on pr.cd_periodicite_remboursement = s.cd_periodicite_remboursement
