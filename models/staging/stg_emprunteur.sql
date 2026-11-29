-- Clean borrowers: one row per id, required fields present, readable birth date.
-- Civility, email and postal code are optional: placeholders ('', '-', 'N/A', 'NULL')
-- became NULL in the deduplicated model, the borrower is kept.
-- Validity rule shared with the snapshot (macros/staging_rules.sql).

select
    id_emprunteur,
    lb_civilite_emprunteur,
    lb_nom_emprunteur,
    lb_prenom_emprunteur,
    dt_naissance_emprunteur,
    lb_email_emprunteur,
    cd_postal_emprunteur,
    cd_departement,
    cd_type_emprunteur,
    cd_statut_emprunteur
from {{ ref('_stg_emprunteur_deduplicated') }}
where {{ emprunteur_is_valid() }}
