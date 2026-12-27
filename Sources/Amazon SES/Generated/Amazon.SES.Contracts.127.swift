public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Tenants: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var tenants: Amazon.SES.Path.V2.Email.Tenants { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Tenants {
    public func createTenant(
        tenantName: String,
        tags: [Amazon.SES.Tag]? = nil,
        suppressionAttributes: Amazon.SES.TenantSuppressionAttributes? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateTenantResponse {
        try await self.contract.v2.email.tenants.createTenant(
            AmazonSESContracts.API.V2.Email.Tenants.Request.CreateTenant(tenantName: tenantName, tags: tags, suppressionAttributes: suppressionAttributes)
        )
    }
}
