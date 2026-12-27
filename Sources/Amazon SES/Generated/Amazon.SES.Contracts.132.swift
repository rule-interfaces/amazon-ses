public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Tenants {
    public struct Get: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Tenants {
    public var get: Amazon.SES.Path.V2.Email.Tenants.Get { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Tenants.Get {
    public func getTenant(tenantName: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetTenantResponse {
        try await self.contract.v2.email.tenants.get.getTenant(AmazonSESContracts.API.V2.Email.Tenants.Get.Request.GetTenant(tenantName: tenantName))
    }
}
