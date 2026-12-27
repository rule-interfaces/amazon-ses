public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Tenants {
    public struct Delete: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Tenants {
    public var delete: Amazon.SES.Path.V2.Email.Tenants.Delete { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Tenants.Delete {
    public func deleteTenant(tenantName: String) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.tenants.delete.deleteTenant(AmazonSESContracts.API.V2.Email.Tenants.Delete.Request.DeleteTenant(tenantName: tenantName))
    }
}
