-- Rejected periodicite_remboursement rows (duplicates / missing values). Incremental: history is kept across runs.
{{ config(
    materialized='incremental',
    unique_key='rejection_id',
    merge_exclude_columns=['rejected_at']
) }}

{{ reference_rejected('_stg_periodicite_remboursement_deduplicated', 'cd_periodicite_remboursement', 'lb_periodicite_remboursement') }}
