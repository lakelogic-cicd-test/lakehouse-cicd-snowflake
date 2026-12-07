-- Runs the generated task files (tasks/<group>/*.sql) in group order. Called by
-- sql/bootstrap.sql with USING (DB, WH, POOL, REPO, BRANCH); deploy/deploy_project.py runs the
-- same files from a laptop. Nothing here names a system.
EXECUTE IMMEDIATE FROM @{{DB}}."pipeline".{{REPO}}/branches/{{BRANCH}}/platform/snowflake/tasks/admin/_setup.sql USING (DB => '{{DB}}', WH => '{{WH}}', POOL => '{{POOL}}', REPO => '{{REPO}}', BRANCH => '{{BRANCH}}', ENV => '{{ENV}}');
EXECUTE IMMEDIATE FROM @{{DB}}."pipeline".{{REPO}}/branches/{{BRANCH}}/platform/snowflake/tasks/admin/_maintenance.sql USING (DB => '{{DB}}', WH => '{{WH}}', POOL => '{{POOL}}', REPO => '{{REPO}}', BRANCH => '{{BRANCH}}', ENV => '{{ENV}}');
EXECUTE IMMEDIATE FROM @{{DB}}."pipeline".{{REPO}}/branches/{{BRANCH}}/platform/snowflake/tasks/data/_mesh_orchestrator.sql USING (DB => '{{DB}}', WH => '{{WH}}', POOL => '{{POOL}}', REPO => '{{REPO}}', BRANCH => '{{BRANCH}}', ENV => '{{ENV}}');
EXECUTE IMMEDIATE FROM @{{DB}}."pipeline".{{REPO}}/branches/{{BRANCH}}/platform/snowflake/tasks/data/marketplace_rideflow.sql USING (DB => '{{DB}}', WH => '{{WH}}', POOL => '{{POOL}}', REPO => '{{REPO}}', BRANCH => '{{BRANCH}}', ENV => '{{ENV}}');
EXECUTE IMMEDIATE FROM @{{DB}}."pipeline".{{REPO}}/branches/{{BRANCH}}/platform/snowflake/tasks/data/payments_stripe.sql USING (DB => '{{DB}}', WH => '{{WH}}', POOL => '{{POOL}}', REPO => '{{REPO}}', BRANCH => '{{BRANCH}}', ENV => '{{ENV}}');
EXECUTE IMMEDIATE FROM @{{DB}}."pipeline".{{REPO}}/branches/{{BRANCH}}/platform/snowflake/tasks/monitor/_slo_checks.sql USING (DB => '{{DB}}', WH => '{{WH}}', POOL => '{{POOL}}', REPO => '{{REPO}}', BRANCH => '{{BRANCH}}', ENV => '{{ENV}}');
EXECUTE IMMEDIATE FROM @{{DB}}."pipeline".{{REPO}}/branches/{{BRANCH}}/platform/snowflake/tasks/privacy/_erasure.sql USING (DB => '{{DB}}', WH => '{{WH}}', POOL => '{{POOL}}', REPO => '{{REPO}}', BRANCH => '{{BRANCH}}', ENV => '{{ENV}}');
EXECUTE IMMEDIATE FROM @{{DB}}."pipeline".{{REPO}}/branches/{{BRANCH}}/platform/snowflake/tasks/privacy/_retention_check.sql USING (DB => '{{DB}}', WH => '{{WH}}', POOL => '{{POOL}}', REPO => '{{REPO}}', BRANCH => '{{BRANCH}}', ENV => '{{ENV}}');
