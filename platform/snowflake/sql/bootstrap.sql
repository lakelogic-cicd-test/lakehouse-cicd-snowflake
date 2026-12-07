-- One-time bootstrap (run in a Snowsight worksheet as a role that can create databases,
-- warehouses and integrations). Creates the database, warehouse and Git repository, then runs
-- sql/setup.sql from the repository. EDIT the ORIGIN below to this project's repository.
CREATE DATABASE IF NOT EXISTS LAKELOGIC_LAKEHOUSE_DEV;
CREATE WAREHOUSE IF NOT EXISTS LAKELOGIC_LAKEHOUSE_WH
  WAREHOUSE_SIZE = XSMALL AUTO_SUSPEND = 60 AUTO_RESUME = TRUE INITIALLY_SUSPENDED = TRUE;
USE DATABASE LAKELOGIC_LAKEHOUSE_DEV;
CREATE SCHEMA IF NOT EXISTS "pipeline";
USE SCHEMA "pipeline";
-- One integration per account, shared by every environment: replacing it drops the grants
-- other environments' roles hold, so it is created only once.
CREATE API INTEGRATION IF NOT EXISTS GIT_API_LAKELOGIC_LAKEHOUSE
  API_PROVIDER = git_https_api
  API_ALLOWED_PREFIXES = ('https://github.com/<owner>')
  ENABLED = TRUE;
CREATE OR REPLACE GIT REPOSITORY LAKELOGIC_LAKEHOUSE_REPO
  API_INTEGRATION = GIT_API_LAKELOGIC_LAKEHOUSE
  ORIGIN = 'https://github.com/<owner>/<repo>';
ALTER GIT REPOSITORY LAKELOGIC_LAKEHOUSE_REPO FETCH;
EXECUTE IMMEDIATE FROM @LAKELOGIC_LAKEHOUSE_REPO/branches/main/platform/snowflake/sql/setup.sql
  USING (DB => 'LAKELOGIC_LAKEHOUSE_DEV', WH => 'LAKELOGIC_LAKEHOUSE_WH', POOL => 'LAKELOGIC_LAKEHOUSE_POOL',
         REPO => 'LAKELOGIC_LAKEHOUSE_REPO', BRANCH => 'main', ENV => 'dev');
