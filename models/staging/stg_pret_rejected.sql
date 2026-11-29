-- Rejected loans with the reason. Incremental: history is kept across runs.
{{ config(
    materialized='incremental',
    unique_key='rejection_id',
    merge_exclude_columns=['rejected_at']
) }}

select
    {{ dbt_utils.generate_surrogate_key(['id_pret_raw', 'dt_pret_raw', 'mt_pret_raw', 'rn']) }} as rejection_id,
    id_pret_raw,
    dt_pret_raw,
    mt_pret_raw,
    tx_interet_pret_raw,
    id_pret,
    dt_pret,
    mt_pret,
    id_emprunteur,
    rn,
    case
        when id_pret is null                            then 'missing_id'
        when dt_pret is null                            then 'invalid_date'
        when mt_pret is null or mt_pret <= 0            then 'invalid_amount'
        when id_emprunteur is null
          or cd_type_pret is null
          or cd_statut_pret is null
          or cd_periodicite_remboursement is null       then 'missing_required_field'
        when rn > 1                                     then 'duplicate_id'
    end as rejected_reason,
    convert_timezone('Europe/Paris', current_timestamp())::timestamp_ntz as rejected_at
from {{ ref('_stg_pret_deduplicated') }}
where id_pret is null
   or dt_pret is null
   or mt_pret is null or mt_pret <= 0
   or id_emprunteur is null
   or cd_type_pret is null
   or cd_statut_pret is null
   or cd_periodicite_remboursement is null
   or rn > 1
