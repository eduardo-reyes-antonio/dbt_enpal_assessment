select
  id::int as activity_type_id,
  name::text as activity_type_name,
  active::text as is_active_raw,
  type::text as activity_type_code
from {{ source('pipedrive', 'activity_types') }}