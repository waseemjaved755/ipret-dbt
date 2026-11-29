{{ config(alias='dim_pret') }}

-- Star schema loan dimension: silver SCD2 versions + labels denormalised
-- (loan type, loan status, repayment frequency).

select
    p.id_dim_pret,
    p.id_pret,
    p.dt_pret,
    year(p.dt_pret)                         as nb_annee_pret,
    tp.cd_type_pret,
    tp.lb_type_pret,
    sp.cd_statut_pret,
    sp.lb_statut_pret,
    pr.cd_periodicite_remboursement,
    pr.lb_periodicite_remboursement,
    p.dt_debut_validite,
    p.dt_fin_validite,
    p.is_current
from {{ ref('dim_pret') }} p
left join {{ ref('dim_type_pret') }} tp                 on tp.id_dim_type_pret = p.id_dim_type_pret
left join {{ ref('dim_statut_pret') }} sp               on sp.id_dim_statut_pret = p.id_dim_statut_pret
left join {{ ref('dim_periodicite_remboursement') }} pr on pr.id_dim_periodicite_remboursement = p.id_dim_periodicite_remboursement
