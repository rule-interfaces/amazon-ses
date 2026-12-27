public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Tenants.Resources {
    public struct Delete: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Tenants.Resources {
    public var delete: Amazon.SES.Path.V2.Email.Tenants.Resources.Delete { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Tenants.Resources.Delete {
    public func deleteTenantResourceAssociation(tenantName: String, resourceArn: String) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.tenants.resources.delete.deleteTenantResourceAssociation(
            AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.Request.DeleteTenantResourceAssociation(tenantName: tenantName, resourceArn: resourceArn)
        )
    }
}
