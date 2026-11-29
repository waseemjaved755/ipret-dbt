-- Repayment fact: one row per repayment.
-- Keys to the dimensions + measures only (no labels). The borrower comes through the loan.

select
    r.id_remboursement,                                 -- degenerate dimension (business id)
    dp.id_dim_pret,
    de.id_dim_emprunteur,
    c.id_dim_calendar                                   as id_dim_calendar_remboursement,
    m.id_dim_mode_remboursement,
    r.mt_rembourse,
    r.mt_capital_paye,
    r.mt_interet_paye
from {{ ref('stg_remboursement') }} r
left join {{ ref('stg_pret') }} p
    on p.id_pret = r.id_pret
left join {{ ref('dim_pret') }} dp
    on dp.id_pret = r.id_pret and dp.is_current
left join {{ ref('dim_emprunteur') }} de
    on de.id_emprunteur = p.id_emprunteur and de.is_current
left join {{ ref('dim_calendar') }} c
    on c.dt_calendar = r.dt_remboursement
left join {{ ref('dim_mode_remboursement') }} m
    on m.cd_mode_remboursement = r.cd_mode_remboursement
