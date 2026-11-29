-- Clean statut_pret reference: one row per code (rn = 1), code and label present
{{ reference_clean('_stg_statut_pret_deduplicated', 'cd_statut_pret', 'lb_statut_pret') }}
