-- Rejected statut_pret rows (duplicates / missing values). Incremental: history is kept across runs.
{{ config(
    materialized='incremental',
    unique_key='rejection_id',
    merge_exclude_columns=['rejected_at']
) }}

{{ reference_rejected('_stg_statut_pret_deduplicated', 'cd_statut_pret', 'lb_statut_pret') }}
