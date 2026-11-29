-- Clean repayments: one row per id, valid date, positive amount, mode and loan present

select
    id_remboursement,
    dt_remboursement,
    mt_rembourse,
    mt_capital_paye,
    mt_interet_paye,
    cd_mode_remboursement,
    id_pret
from {{ ref('_stg_remboursement_deduplicated') }}
where rn = 1
  and id_remboursement is not null
  and dt_remboursement is not null
  and mt_rembourse > 0
  and id_pret is not null
  and cd_mode_remboursement is not null
