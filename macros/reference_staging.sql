{#
    The 6 reference tables (code + label) share the same cleaning logic.
    These macros keep the 3 staging files per reference table short.
#}


{# _stg_<ref>_deduplicated: clean code/label and number the rows per code.
   rn = 1 is the row kept; among duplicates we prefer the row that was already clean in the file. #}
{% macro reference_deduplicated(source_table, code_col, label_col) %}
with source as (
    select * from {{ source('bronze', source_table) }}
),

cleaned as (
    select
        {{ code_col }}                  as {{ code_col }}_raw,
        {{ label_col }}                 as {{ label_col }}_raw,
        {{ clean_code(code_col) }}      as {{ code_col }},
        {{ clean_text(label_col) }}     as {{ label_col }}
    from source
)

select
    *,
    row_number() over (
        partition by {{ code_col }}
        order by
            iff({{ code_col }}_raw = {{ code_col }} and {{ label_col }}_raw = {{ label_col }}, 0, 1),
            {{ label_col }}
    ) as rn
from cleaned
{% endmacro %}


{# stg_<ref>: valid, unique rows #}
{% macro reference_clean(dedup_model, code_col, label_col) %}
select
    {{ code_col }},
    {{ label_col }}
from {{ ref(dedup_model) }}
where rn = 1
  and {{ code_col }} is not null
  and {{ label_col }} is not null
{% endmacro %}


{# stg_<ref>_rejected: every row not kept, with the reason #}
{% macro reference_rejected(dedup_model, code_col, label_col) %}
select
    {{ dbt_utils.generate_surrogate_key([code_col ~ '_raw', label_col ~ '_raw', 'rn']) }} as rejection_id,
    {{ code_col }}_raw,
    {{ label_col }}_raw,
    {{ code_col }},
    {{ label_col }},
    rn,
    case
        when {{ code_col }} is null  then 'missing_code'
        when {{ label_col }} is null then 'missing_label'
        when rn > 1                  then 'duplicate_code'
    end as rejected_reason,
    convert_timezone('Europe/Paris', current_timestamp())::timestamp_ntz as rejected_at
from {{ ref(dedup_model) }}
where {{ code_col }} is null
   or {{ label_col }} is null
   or rn > 1
{% endmacro %}
