{{ config(alias='dim_mode_remboursement') }}

-- Star schema repayment-method dimension (used by fact_remboursement)
select * from {{ ref('dim_mode_remboursement') }}
