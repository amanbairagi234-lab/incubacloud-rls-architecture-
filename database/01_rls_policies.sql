-- Enable Row-Level Security on tenant-scoped tables
ALTER TABLE "Submission" ENABLE ROW LEVEL SECURITY;
ALTER TABLE "Submission" FORCE ROW LEVEL SECURITY;

-- Policy: Restrict SELECT, INSERT, UPDATE, DELETE to the active session tenant
CREATE POLICY tenant_isolation_policy ON "Submission"
    USING ("tenantId" = current_setting('app.current_tenant_id', true)::uuid)
    WITH CHECK ("tenantId" = current_setting('app.current_tenant_id', true)::uuid);
