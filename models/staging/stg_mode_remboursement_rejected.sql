-- Rejected mode_remboursement rows (duplicates / missing values). Incremental: history is kept across runs.
{{ config(
    materialized='incremental',
    unique_key='rejection_id',
    merge_exclude_columns=['rejected_at']
) }}

{{ reference_rejected('_stg_mode_remboursement_deduplicated', 'cd_mode_remboursement', 'lb_mode_remboursement') }}
