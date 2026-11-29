-- Loan fact: one row per loan granted.
-- Keys to the dimensions + measures only (no labels).
-- SCD2 dimensions are joined on their CURRENT version (is_current): the snapshot validity
-- dates are load dates, not business dates, so a point-in-time join on dt_pret would not match.

select
    p.id_pret,                                          -- degenerate dimension (business id)
    dp.id_dim_pret,
    de.id_dim_emprunteur,
    c.id_dim_calendar                                   as id_dim_calendar_pret,
    p.mt_pret,
    p.nb_duree_remboursement,
    p.tx_interet_pret
from {{ ref('stg_pret') }} p
left join {{ ref('dim_pret') }} dp
    on dp.id_pret = p.id_pret and dp.is_current
left join {{ ref('dim_emprunteur') }} de
    on de.id_emprunteur = p.id_emprunteur and de.is_current
left join {{ ref('dim_calendar') }} c
    on c.dt_calendar = p.dt_pret
