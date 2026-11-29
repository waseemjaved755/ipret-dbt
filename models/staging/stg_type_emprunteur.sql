-- Clean type_emprunteur reference: one row per code (rn = 1), code and label present
{{ reference_clean('_stg_type_emprunteur_deduplicated', 'cd_type_emprunteur', 'lb_type_emprunteur') }}
