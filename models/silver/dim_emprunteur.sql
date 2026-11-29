-- SCD Type 2 borrower dimension, built from the snapshot snap_emprunteur.
-- One row per borrower VERSION. Stores foreign keys to the sub-dimensions, not the labels.
--   dt_debut_validite / dt_fin_validite : validity period of the version (null end = current)
--   is_current                          : true for the latest version of each borrower

select
    row_number() over (order by s.id_emprunteur, s.dbt_valid_from)  as id_dim_emprunteur,
    s.id_emprunteur,
    s.lb_civilite_emprunteur,
    s.lb_nom_emprunteur,
    s.lb_prenom_emprunteur,
    s.dt_naissance_emprunteur,
    s.lb_email_emprunteur,
    s.cd_postal_emprunteur,
    te.id_dim_type_emprunteur,
    se.id_dim_statut_emprunteur,
    d.id_dim_departement,
    s.dbt_valid_from                                                as dt_debut_validite,
    s.dbt_valid_to                                                  as dt_fin_validite,
    s.dbt_valid_to is null                                          as is_current,
    s.dbt_scd_id
from {{ ref('snap_emprunteur') }} s
left join {{ ref('dim_type_emprunteur') }} te
    on te.cd_type_emprunteur = s.cd_type_emprunteur
left join {{ ref('dim_statut_emprunteur') }} se
    on se.cd_statut_emprunteur = s.cd_statut_emprunteur
left join {{ ref('dim_departement') }} d
    on d.cd_departement = s.cd_departement
