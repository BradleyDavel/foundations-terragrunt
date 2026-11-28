-- Structure only: database, extensions, schemas and search_path.
-- Every GRANT lives in auth_setup.sql, which runs after this file.

SELECT format('CREATE DATABASE %I', :'db_name')
    WHERE NOT EXISTS (SELECT 1 FROM pg_database WHERE datname = :'db_name') \gexec
\connect :db_name

ALTER DATABASE :"db_name" RESET search_path;
ALTER ROLE admin_user RESET search_path;

CREATE EXTENSION IF NOT EXISTS postgis WITH SCHEMA public;

-- Create schemas
CREATE SCHEMA IF NOT EXISTS "auth";
CREATE SCHEMA IF NOT EXISTS "kratos";
CREATE SCHEMA IF NOT EXISTS "organisation";
CREATE SCHEMA IF NOT EXISTS "application";
CREATE SCHEMA IF NOT EXISTS "content";
CREATE SCHEMA IF NOT EXISTS "rostering";
CREATE SCHEMA IF NOT EXISTS "workflow";
CREATE SCHEMA IF NOT EXISTS "planning";
CREATE SCHEMA IF NOT EXISTS "safer_staffing";
CREATE SCHEMA IF NOT EXISTS "integration";
CREATE SCHEMA IF NOT EXISTS "compliance";
CREATE SCHEMA IF NOT EXISTS "leave";
CREATE SCHEMA IF NOT EXISTS "reference_data";
CREATE SCHEMA IF NOT EXISTS "insourcing";
CREATE SCHEMA IF NOT EXISTS "appraisal";
CREATE SCHEMA IF NOT EXISTS "exception_reporting";
CREATE SCHEMA IF NOT EXISTS "messages";

-- DEPRECATED 03/04/2026 - these schemas are no longer used
CREATE SCHEMA IF NOT EXISTS "aimwel";
CREATE SCHEMA IF NOT EXISTS "allocate";

-- Set default search path
ALTER DATABASE :"db_name"
    SET search_path TO auth, kratos, organisation, application, content, rostering, workflow, planning, safer_staffing, integration, compliance, leave, reference_data, insourcing, appraisal, exception_reporting, messages;

DO $$
BEGIN
        RAISE NOTICE 'Schemas created: auth, kratos, organisation, application, content, rostering, workflow, planning, safer_staffing, integration, compliance, leave, reference_data, insourcing, appraisal, exception_reporting, messages, aimwel, allocate';
END
$$;
