-- Clean periodicite_remboursement reference: one row per code (rn = 1), code and label present
{{ reference_clean('_stg_periodicite_remboursement_deduplicated', 'cd_periodicite_remboursement', 'lb_periodicite_remboursement') }}
