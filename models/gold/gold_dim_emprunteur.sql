{{ config(alias='dim_emprunteur') }}

-- Star schema borrower dimension: silver SCD2 versions + all labels denormalised
-- (type, status, department, region) + age bands, ready for reporting.

select
    e.id_dim_emprunteur,
    e.id_emprunteur,
    e.lb_civilite_emprunteur,
    e.lb_nom_emprunteur,
    e.lb_prenom_emprunteur,
    e.lb_prenom_emprunteur || ' ' || e.lb_nom_emprunteur           as lb_nom_complet,
    e.dt_naissance_emprunteur,
    datediff(year, e.dt_naissance_emprunteur, current_date())
        - iff(dateadd(year, datediff(year, e.dt_naissance_emprunteur, current_date()), e.dt_naissance_emprunteur) > current_date(), 1, 0)
                                                                    as nb_age,
    case
        when nb_age < 25 then '18-24'
        when nb_age < 35 then '25-34'
        when nb_age < 50 then '35-49'
        when nb_age < 65 then '50-64'
        else '65+'
    end                                                             as lb_tranche_age,
    e.lb_email_emprunteur,
    e.cd_postal_emprunteur,
    te.cd_type_emprunteur,
    te.lb_type_emprunteur,
    se.cd_statut_emprunteur,
    se.lb_statut_emprunteur,
    d.cd_departement,
    coalesce(d.lb_departement, 'Inconnu')                           as lb_departement,
    r.cd_region,
    coalesce(r.lb_region, 'Inconnue')                               as lb_region,
    e.dt_debut_validite,
    e.dt_fin_validite,
    e.is_current
from {{ ref('dim_emprunteur') }} e
left join {{ ref('dim_type_emprunteur') }} te   on te.id_dim_type_emprunteur = e.id_dim_type_emprunteur
left join {{ ref('dim_statut_emprunteur') }} se on se.id_dim_statut_emprunteur = e.id_dim_statut_emprunteur
left join {{ ref('dim_departement') }} d        on d.id_dim_departement = e.id_dim_departement
left join {{ ref('dim_region') }} r             on r.id_dim_region = d.id_dim_region
