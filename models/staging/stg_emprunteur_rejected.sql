-- Rejected borrowers with the reason. Incremental: history is kept across runs.
{{ config(
    materialized='incremental',
    unique_key='rejection_id',
    merge_exclude_columns=['rejected_at']
) }}

select
    {{ dbt_utils.generate_surrogate_key(['id_emprunteur_raw', 'lb_nom_emprunteur', 'lb_prenom_emprunteur', 'dt_naissance_emprunteur_raw', 'rn']) }} as rejection_id,
    id_emprunteur_raw,
    id_emprunteur,
    lb_nom_emprunteur,
    lb_prenom_emprunteur,
    dt_naissance_emprunteur_raw,
    cd_type_emprunteur,
    cd_statut_emprunteur,
    rn,
    case
        when id_emprunteur is null                      then 'missing_id'
        when lb_nom_emprunteur is null
          or lb_prenom_emprunteur is null
          or cd_type_emprunteur is null
          or cd_statut_emprunteur is null               then 'missing_required_field'
        when dt_naissance_emprunteur_raw is not null
         and dt_naissance_emprunteur is null            then 'invalid_date'
        when rn > 1                                     then 'duplicate_id'
    end as rejected_reason,
    convert_timezone('Europe/Paris', current_timestamp())::timestamp_ntz as rejected_at
from {{ ref('_stg_emprunteur_deduplicated') }}
where id_emprunteur is null
   or lb_nom_emprunteur is null
   or lb_prenom_emprunteur is null
   or cd_type_emprunteur is null
   or cd_statut_emprunteur is null
   or (dt_naissance_emprunteur_raw is not null and dt_naissance_emprunteur is null)
   or rn > 1
