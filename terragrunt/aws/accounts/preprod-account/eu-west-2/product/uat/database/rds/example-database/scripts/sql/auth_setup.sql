-- Permissions only: who may do what. Runs after schema_setup.sql, which owns the
-- database, extensions, schemas and search_path.

-- Grant privileges to the bootstrapping user
GRANT ALL PRIVILEGES ON SCHEMA "auth" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "kratos" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "organisation" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "application" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "content" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "rostering" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "workflow" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "planning" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "safer_staffing" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "integration" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "compliance" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "leave" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "reference_data" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "insourcing" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "appraisal" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "exception_reporting" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "messages" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "aimwel" TO CURRENT_USER;
GRANT ALL PRIVILEGES ON SCHEMA "allocate" TO CURRENT_USER;

-- Grant privileges to the application user
GRANT ALL PRIVILEGES ON DATABASE :"db_name" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "auth" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "kratos" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "organisation" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "application" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "content" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "rostering" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "workflow" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "planning" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "safer_staffing" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "integration" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "compliance" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "leave" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "reference_data" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "insourcing" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "appraisal" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "exception_reporting" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "messages" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "aimwel" TO db_user;
GRANT ALL PRIVILEGES ON SCHEMA "allocate" TO db_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA auth, kratos, organisation, application, content, rostering, workflow, planning, safer_staffing, integration, compliance, leave, reference_data, insourcing, appraisal, exception_reporting, messages, aimwel, "allocate" TO db_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA auth, kratos, organisation, application, content, rostering, workflow, planning, safer_staffing, integration, compliance, leave, reference_data, insourcing, appraisal, exception_reporting, messages, aimwel, "allocate" TO db_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA auth, kratos, organisation, application, content, rostering, workflow, planning, safer_staffing, integration, compliance, leave, reference_data, insourcing, appraisal, exception_reporting, messages, aimwel, "allocate"
  GRANT ALL PRIVILEGES ON TABLES TO db_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA auth, kratos, organisation, application, content, rostering, workflow, planning, safer_staffing, integration, compliance, leave, reference_data, insourcing, appraisal, exception_reporting, messages, aimwel, "allocate"
  GRANT ALL PRIVILEGES ON SEQUENCES TO db_user;
