// Wraps database operations in a transaction scoped to the authenticated tenant
async function withTenantContext(prisma, tenantId, callback) {
  return prisma.$transaction(async (tx) => {
    await tx.$executeRaw`SELECT set_config('app.current_tenant_id', ${tenantId}, true)`;
    return callback(tx);
  });
}

module.exports = { withTenantContext };
