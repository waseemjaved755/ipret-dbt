-- Rejected type_pret rows (duplicates / missing values). Incremental: history is kept across runs.
{{ config(
    materialized='incremental',
    unique_key='rejection_id',
    merge_exclude_columns=['rejected_at']
) }}

{{ reference_rejected('_stg_type_pret_deduplicated', 'cd_type_pret', 'lb_type_pret') }}
