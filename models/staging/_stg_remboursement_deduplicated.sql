-- Bronze TB_REMBOURSEMENT -> parsed dates (6 formats), French amounts ('1 484,39', '104,53 €', '999.99'),
-- cleaned codes, row number per repayment id

with source as (
    select * from {{ source('bronze', 'tb_remboursement') }}
),

cleaned as (
    select
        -- raw values kept for traceability in the rejected model
        id_remboursement                                as id_remboursement_raw,
        dt_remboursement                                as dt_remboursement_raw,
        mt_rembourse                                    as mt_rembourse_raw,

        try_to_number({{ clean_text('id_remboursement') }})     as id_remboursement,
        {{ parse_date_fr('dt_remboursement') }}                 as dt_remboursement,
        {{ parse_amount_fr('mt_rembourse') }}                   as mt_rembourse,
        {{ parse_amount_fr('mt_capital_paye') }}                as mt_capital_paye,
        {{ parse_amount_fr('mt_interet_paye') }}                as mt_interet_paye,
        {{ clean_code('cd_mode_remboursement') }}               as cd_mode_remboursement,
        try_to_number({{ clean_text('id_pret') }})              as id_pret
    from source
)

select
    *,
    row_number() over (partition by id_remboursement order by id_remboursement) as rn
from cleaned
