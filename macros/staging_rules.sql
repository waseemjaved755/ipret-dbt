{#
    Cleaning rules for borrowers and loans, written ONCE and used by:
      - the staging models (_stg_*_deduplicated, stg_*)
      - the snapshots (snap_emprunteur, snap_pret)
    The snapshots read bronze directly through these macros, so `dbt snapshot` works
    right after the Talend load, before `dbt run` (presentation order of the brief).
#}


{# ---------- Borrowers ---------- #}

{% macro emprunteur_deduplicated() %}
with source as (
    select * from {{ source('bronze', 'tb_emprunteur') }}
),

cleaned as (
    select
        -- raw values kept for traceability in the rejected model
        id_emprunteur                                   as id_emprunteur_raw,
        dt_naissance_emprunteur                         as dt_naissance_emprunteur_raw,

        try_to_number({{ clean_text('id_emprunteur') }})        as id_emprunteur,
        {{ clean_text('lb_civilite_emprunteur') }}              as lb_civilite_emprunteur,
        {{ clean_text('lb_nom_emprunteur') }}                   as lb_nom_emprunteur,
        {{ clean_text('lb_prenom_emprunteur') }}                as lb_prenom_emprunteur,
        {{ parse_date_fr('dt_naissance_emprunteur') }}          as dt_naissance_emprunteur,
        lower({{ clean_text('lb_email_emprunteur') }})          as lb_email_emprunteur,
        {{ clean_text('cd_postal_emprunteur') }}                as cd_postal_emprunteur,
        {{ clean_code('cd_type_emprunteur') }}                  as cd_type_emprunteur,
        {{ clean_code('cd_statut_emprunteur') }}                as cd_statut_emprunteur
    from source
)

select
    *,
    {{ departement_from_postal('cd_postal_emprunteur') }}       as cd_departement,
    row_number() over (partition by id_emprunteur order by id_emprunteur) as rn
from cleaned
{% endmacro %}


{# A borrower is kept when it is the first row of its id and all required fields are valid #}
{% macro emprunteur_is_valid() -%}
    rn = 1
    and id_emprunteur is not null
    and lb_nom_emprunteur is not null
    and lb_prenom_emprunteur is not null
    and cd_type_emprunteur is not null
    and cd_statut_emprunteur is not null
    and not (dt_naissance_emprunteur_raw is not null and dt_naissance_emprunteur is null)
{%- endmacro %}


{# ---------- Loans ---------- #}

{% macro pret_deduplicated() %}
with source as (
    select * from {{ source('bronze', 'tb_pret') }}
),

cleaned as (
    select
        -- raw values kept for traceability in the rejected model
        id_pret                                         as id_pret_raw,
        dt_pret                                         as dt_pret_raw,
        mt_pret                                         as mt_pret_raw,
        tx_interet_pret                                 as tx_interet_pret_raw,

        try_to_number({{ clean_text('id_pret') }})              as id_pret,
        {{ parse_date_fr('dt_pret') }}                          as dt_pret,
        {{ parse_amount_fr('mt_pret') }}                        as mt_pret,
        try_to_number({{ clean_text('nb_duree_remboursement') }}) as nb_duree_remboursement,
        {{ parse_amount_fr('tx_interet_pret', 6, 3) }}          as tx_interet_pret,
        {{ clean_code('cd_type_pret') }}                        as cd_type_pret,
        try_to_number({{ clean_text('id_emprunteur') }})        as id_emprunteur,
        {{ clean_code('cd_statut_pret') }}                      as cd_statut_pret,
        {{ clean_code('cd_periodicite_remboursement') }}        as cd_periodicite_remboursement
    from source
)

select
    *,
    row_number() over (partition by id_pret order by id_pret) as rn
from cleaned
{% endmacro %}


{# A loan is kept when it is the first row of its id, with a valid date, a positive amount and all codes #}
{% macro pret_is_valid() -%}
    rn = 1
    and id_pret is not null
    and dt_pret is not null
    and mt_pret > 0
    and id_emprunteur is not null
    and cd_type_pret is not null
    and cd_statut_pret is not null
    and cd_periodicite_remboursement is not null
{%- endmacro %}
