-- Bronze TB_EMPRUNTEUR -> cleaned and typed columns, department derived from postal code,
-- row number per borrower id (rn > 1 = duplicate).
-- Logic lives in macros/staging_rules.sql (shared with the snapshot snap_emprunteur).
{{ emprunteur_deduplicated() }}
