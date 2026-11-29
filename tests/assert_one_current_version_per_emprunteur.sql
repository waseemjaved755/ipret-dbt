-- SCD2 rule: each borrower must have exactly one current version in dim_emprunteur.
select id_emprunteur, count(*) as nb_current
from {{ ref('dim_emprunteur') }}
where is_current
group by id_emprunteur
having count(*) <> 1
