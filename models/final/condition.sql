with source_data as (
  {{ dbt_utils.union_relations(
    relations = [ ref('int_enc_diagnosis'), ref('int_problem_list') ]
  ) }}
),
deduplicated as (
  {{ dbt_utils.deduplicate(
    relation = 'source_data',
    partition_by = "patient_id, encounter_id, source_code",
    order_by = "onset_date ASC NULLS LAST",
  ) }}
)
select
  *
from
  deduplicated