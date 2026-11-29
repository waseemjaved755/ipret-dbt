-- SCD2 rule: each loan must have exactly one current version in dim_pret.
select id_pret, count(*) as nb_current
from {{ ref('dim_pret') }}
where is_current
group by id_pret
having count(*) <> 1
