public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Tenant {
    public struct Suppression: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Tenant {
    public var suppression: Amazon.SES.Path.V2.Email.Tenant.Suppression { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Tenant.Suppression {
    public func putTenantSuppressionAttributes(
        tenantName: String,
        suppressedReasons: [AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressedReasons]? = nil,
        suppressionScope: AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressionScope? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.tenant.suppression.putTenantSuppressionAttributes(
            AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes(tenantName: tenantName, suppressedReasons: suppressedReasons, suppressionScope: suppressionScope)
        )
    }
}
