-- Departments and regions from the dbt seed ref_departement.csv (read with ref(), not source())

select
    trim(code_departement)  as cd_departement,
    trim(lib_departement)   as lb_departement,
    trim(code_region)       as cd_region,
    trim(lib_region)        as lb_region
from {{ ref('ref_departement') }}
