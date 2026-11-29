-- Rejected repayments with the reason. Incremental: history is kept across runs.
{{ config(
    materialized='incremental',
    unique_key='rejection_id',
    merge_exclude_columns=['rejected_at']
) }}

select
    {{ dbt_utils.generate_surrogate_key(['id_remboursement_raw', 'dt_remboursement_raw', 'mt_rembourse_raw', 'rn']) }} as rejection_id,
    id_remboursement_raw,
    dt_remboursement_raw,
    mt_rembourse_raw,
    id_remboursement,
    dt_remboursement,
    mt_rembourse,
    id_pret,
    rn,
    case
        when id_remboursement is null                   then 'missing_id'
        when dt_remboursement is null                   then 'invalid_date'
        when mt_rembourse is null or mt_rembourse <= 0  then 'invalid_amount'
        when id_pret is null
          or cd_mode_remboursement is null              then 'missing_required_field'
        when rn > 1                                     then 'duplicate_id'
    end as rejected_reason,
    convert_timezone('Europe/Paris', current_timestamp())::timestamp_ntz as rejected_at
from {{ ref('_stg_remboursement_deduplicated') }}
where id_remboursement is null
   or dt_remboursement is null
   or mt_rembourse is null or mt_rembourse <= 0
   or id_pret is null
   or cd_mode_remboursement is null
   or rn > 1
