-- Clean loans: one row per id, valid date, positive amount, all codes and borrower present.
-- Validity rule shared with the snapshot (macros/staging_rules.sql).

select
    id_pret,
    dt_pret,
    mt_pret,
    nb_duree_remboursement,
    tx_interet_pret,
    cd_type_pret,
    id_emprunteur,
    cd_statut_pret,
    cd_periodicite_remboursement
from {{ ref('_stg_pret_deduplicated') }}
where {{ pret_is_valid() }}
