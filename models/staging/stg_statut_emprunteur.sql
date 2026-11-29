-- Clean statut_emprunteur reference: one row per code (rn = 1), code and label present
{{ reference_clean('_stg_statut_emprunteur_deduplicated', 'cd_statut_emprunteur', 'lb_statut_emprunteur') }}
