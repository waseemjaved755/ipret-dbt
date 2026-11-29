-- Calendar dimension: generated date spine (not from a source), 2015-01-01 .. 2030-12-31.
-- id_dim_calendar = YYYYMMDD (readable and stable key).

with spine as (
    {{ dbt_utils.date_spine(
        datepart="day",
        start_date="cast('2015-01-01' as date)",
        end_date="cast('2031-01-01' as date)"
    ) }}
)

select
    to_number(to_char(date_day, 'YYYYMMDD'))        as id_dim_calendar,
    date_day                                        as dt_calendar,
    year(date_day)                                  as nb_annee,
    quarter(date_day)                               as nb_trimestre,
    'T' || quarter(date_day) || ' ' || year(date_day) as lb_trimestre,
    month(date_day)                                 as nb_mois,
    decode(month(date_day),
        1, 'Janvier', 2, 'Février', 3, 'Mars', 4, 'Avril', 5, 'Mai', 6, 'Juin',
        7, 'Juillet', 8, 'Août', 9, 'Septembre', 10, 'Octobre', 11, 'Novembre', 12, 'Décembre')
                                                    as lb_mois,
    to_char(date_day, 'YYYY-MM')                    as lb_annee_mois,
    weekofyear(date_day)                            as nb_semaine,
    day(date_day)                                   as nb_jour,
    dayofweekiso(date_day)                          as nb_jour_semaine,
    decode(dayofweekiso(date_day),
        1, 'Lundi', 2, 'Mardi', 3, 'Mercredi', 4, 'Jeudi', 5, 'Vendredi', 6, 'Samedi', 7, 'Dimanche')
                                                    as lb_jour_semaine,
    dayofweekiso(date_day) in (6, 7)                as is_weekend
from spine
