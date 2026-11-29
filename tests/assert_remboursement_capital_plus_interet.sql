-- Business rule: amount paid = capital paid + interest paid (1 cent tolerance).
-- Warning only: a mismatch is a data-quality signal, not a pipeline failure.
{{ config(severity='warn') }}

select id_remboursement, mt_rembourse, mt_capital_paye, mt_interet_paye
from {{ ref('fact_remboursement') }}
where abs(mt_capital_paye + mt_interet_paye - mt_rembourse) > 0.01
