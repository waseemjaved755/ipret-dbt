{#
    SCD Type 2 on loans.
    A loan's status evolves over its life (SP001 En cours -> SP002 Soldé / SP003 Impayé),
    and its repayment frequency can be renegotiated. Each change creates a new version.
    Amount, rate and duration are contract values: they are measures in fact_pret.

    It reads the cleaned staging model stg_pret with ref(), so the lineage is
    source('bronze') -> staging -> snapshot -> silver dimension -> gold dimension.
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
from {{ ref('stg_pret') }}

{% endsnapshot %}
