-- Inventory: tables
SELECT
  table_schema,
  table_name,
  engine,
  table_rows
FROM information_schema.tables
WHERE table_schema = 'petclinic'
ORDER BY table_name;

-- Inventory: triggers
SELECT trigger_schema, trigger_name, event_object_table, action_timing, event_manipulation
FROM information_schema.triggers
WHERE trigger_schema = 'petclinic'
ORDER BY trigger_name;

-- Inventory: routines (procedures/functions)
SELECT routine_schema, routine_name, routine_type
FROM information_schema.routines
WHERE routine_schema = 'petclinic'
ORDER BY routine_type, routine_name;

-- Inventory: events
SELECT event_schema, event_name, status, interval_value, interval_field
FROM information_schema.events
WHERE event_schema = 'petclinic'
ORDER BY event_name;
