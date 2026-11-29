{#
    SCD Type 2 on borrowers.
    Each `dbt snapshot` compares the current clean borrower with the latest stored version.
    If one of the check_cols changed, dbt closes the old version (dbt_valid_to = now)
    and inserts a new one (dbt_valid_from = now, dbt_valid_to = null).

    It reads bronze through the shared cleaning macros (macros/staging_rules.sql), so it
    works right after the Talend load, even before `dbt run` has built the staging views.
#}
{% snapshot snap_emprunteur %}

{{ config(
    target_schema='silver',
    unique_key='id_emprunteur',
    strategy='check',
    check_cols=[
        'lb_civilite_emprunteur',
        'lb_nom_emprunteur',
        'lb_prenom_emprunteur',
        'lb_email_emprunteur',
        'cd_postal_emprunteur',
        'cd_type_emprunteur',
        'cd_statut_emprunteur'
    ]
) }}

select
    id_emprunteur,
    lb_civilite_emprunteur,
    lb_nom_emprunteur,
    lb_prenom_emprunteur,
    dt_naissance_emprunteur,
    lb_email_emprunteur,
    cd_postal_emprunteur,
    cd_departement,
    cd_type_emprunteur,
    cd_statut_emprunteur
from ( {{ emprunteur_deduplicated() }} )
where {{ emprunteur_is_valid() }}

{% endsnapshot %}
