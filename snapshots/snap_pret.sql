{#
    SCD Type 2 on loans.
    A loan's status evolves over its life (SP001 En cours -> SP002 Soldé / SP003 Impayé),
    and its repayment frequency can be renegotiated. Each change creates a new version.
    Amount, rate and duration are contract values: they are measures in fact_pret.

    It reads bronze through the shared cleaning macros (macros/staging_rules.sql), so it
    works right after the Talend load, even before `dbt run` has built the staging views.
#}
{% snapshot snap_pret %}

{{ config(
    target_schema='silver',
    unique_key='id_pret',
    strategy='check',
    check_cols=[
        'cd_statut_pret',
        'cd_periodicite_remboursement'
    ]
) }}

select
    id_pret,
    dt_pret,
    cd_type_pret,
    cd_statut_pret,
    cd_periodicite_remboursement,
    id_emprunteur
from ( {{ pret_deduplicated() }} )
where {{ pret_is_valid() }}

{% endsnapshot %}
