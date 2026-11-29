{{ config(alias='fact_remboursement') }}

-- Star schema repayment fact: keys to the gold dimensions + measures only
select
    id_remboursement,
    id_dim_pret,
    id_dim_emprunteur,
    id_dim_calendar_remboursement,
    id_dim_mode_remboursement,
    mt_rembourse,
    mt_capital_paye,
    mt_interet_paye
from {{ ref('fact_remboursement') }}
