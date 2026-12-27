public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Tenants {
    public struct Resources: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Tenants {
    public var resources: Amazon.SES.Path.V2.Email.Tenants.Resources { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Tenants.Resources {
    public func createTenantResourceAssociation(tenantName: String, resourceArn: String) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.tenants.resources.createTenantResourceAssociation(
            AmazonSESContracts.API.V2.Email.Tenants.Resources.Request.CreateTenantResourceAssociation(tenantName: tenantName, resourceArn: resourceArn)
        )
    }
}
