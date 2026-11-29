{#
    Reusable cleaning rules for the raw (VARCHAR) bronze columns.
    Used by every staging "_deduplicated" model.
#}


{# Trim, collapse repeated spaces, and turn placeholder values into NULL.
   ' Prêt  automobile ' -> 'Prêt automobile' ; '', '-', 'N/A', 'NULL' -> null #}
{% macro clean_text(column) -%}
    case
        when upper(trim({{ column }})) in ('', '-', 'N/A', 'NULL') then null
        else regexp_replace(trim({{ column }}), ' +', ' ')
    end
{%- endmacro %}


{# Business code: cleaned + upper case. 'TP003 ' -> 'TP003' #}
{% macro clean_code(column) -%}
    upper({{ clean_text(column) }})
{%- endmacro %}


{# Parse the 6 date formats found in the files into a DATE (null if unreadable).
   dd/mm/yyyy, dd-mm-yyyy, dd.mm.yyyy, yyyy-mm-dd, dd/mm/yy (16 -> 2016),
   each possibly surrounded by spaces. #}
{% macro parse_date_fr(column) -%}
    case
        when regexp_like(trim({{ column }}), '^[0-9]{2}/[0-9]{2}/[0-9]{4}$')
            then try_to_date(trim({{ column }}), 'DD/MM/YYYY')
        when regexp_like(trim({{ column }}), '^[0-9]{2}-[0-9]{2}-[0-9]{4}$')
            then try_to_date(trim({{ column }}), 'DD-MM-YYYY')
        when regexp_like(trim({{ column }}), '^[0-9]{2}[.][0-9]{2}[.][0-9]{4}$')
            then try_to_date(trim({{ column }}), 'DD.MM.YYYY')
        when regexp_like(trim({{ column }}), '^[0-9]{4}-[0-9]{2}-[0-9]{2}$')
            then try_to_date(trim({{ column }}), 'YYYY-MM-DD')
        when regexp_like(trim({{ column }}), '^[0-9]{2}/[0-9]{2}/[0-9]{2}$')
            then try_to_date(trim({{ column }}), 'DD/MM/YY')
    end
{%- endmacro %}


{# Parse a French-formatted number into NUMBER (null if unreadable).
   '444 000,00' -> 444000.00 ; '35 000,00 €' -> 35000.00 ; '3,68 %' -> 3.68 ; '999.99' -> 999.99
   Keeps only digits, comma, dot and minus, then uses '.' as decimal separator. #}
{% macro parse_amount_fr(column, precision=18, scale=2) -%}
    try_to_number(
        replace(regexp_replace({{ column }}, '[^0-9,.-]', ''), ',', '.'),
        {{ precision }}, {{ scale }}
    )
{%- endmacro %}


{# French department code from a postal code:
   97xxx -> 3 digits (971..976), Corsica 200xx/201xx -> 2A, 202xx..206xx -> 2B, else 2 digits. #}
{% macro departement_from_postal(column) -%}
    case
        when not regexp_like({{ column }}, '^[0-9]{5}$') then null
        when left({{ column }}, 2) = '97' then left({{ column }}, 3)
        when left({{ column }}, 2) = '20' then iff({{ column }} < '20200', '2A', '2B')
        else left({{ column }}, 2)
    end
{%- endmacro %}
