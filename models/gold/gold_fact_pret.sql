{{ config(alias='fact_pret') }}

-- Star schema loan fact: keys to the gold dimensions + measures only
select
    id_pret,
    id_dim_pret,
    id_dim_emprunteur,
    id_dim_calendar_pret,
    mt_pret,
    nb_duree_remboursement,
    tx_interet_pret
from {{ ref('fact_pret') }}
