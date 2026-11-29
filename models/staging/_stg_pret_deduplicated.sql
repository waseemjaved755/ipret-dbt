-- Bronze TB_PRET -> parsed dates (6 formats), French amounts/rates ('444 000,00 €', '3,68 %'),
-- cleaned codes, row number per loan id (the file contains 2,000 exact duplicate rows).
-- Logic lives in macros/staging_rules.sql (shared with the snapshot snap_pret).
{{ pret_deduplicated() }}
