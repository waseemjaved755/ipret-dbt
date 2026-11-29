-- Clean mode_remboursement reference: one row per code (rn = 1), code and label present
{{ reference_clean('_stg_mode_remboursement_deduplicated', 'cd_mode_remboursement', 'lb_mode_remboursement') }}
