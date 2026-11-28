-- 1. Enable extension
CREATE EXTENSION IF NOT EXISTS vector WITH SCHEMA public;

ALTER DATABASE ai_workers RESET search_path;
ALTER ROLE admin_user RESET search_path;

CREATE SCHEMA IF NOT EXISTS compliance;
CREATE SCHEMA IF NOT EXISTS template;
CREATE SCHEMA IF NOT EXISTS rostering;
CREATE SCHEMA IF NOT EXISTS generic;
CREATE SCHEMA IF NOT EXISTS crm;

GRANT ALL PRIVILEGES ON SCHEMA compliance TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA template TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA rostering TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA generic TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA crm TO CURRENT_USER;

ALTER DATABASE ai_workers SET search_path TO compliance, template, rostering, generic, crm, public;

-- Log completion
DO $$
BEGIN
  RAISE NOTICE 'Schemas created: compliance, template, rostering, generic, crm';
END
$$;
