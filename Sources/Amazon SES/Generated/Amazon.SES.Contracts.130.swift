public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Tenants.Resources {
    public struct List: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Tenants.Resources {
    public var list: Amazon.SES.Path.V2.Email.Tenants.Resources.List { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Tenants.Resources.List {
    public func listTenantResources(
        tenantName: String,
        filter: [String: String]? = nil,
        pageSize: Int32? = nil,
        nextToken: String? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListTenantResourcesResponse {
        try await self.contract.v2.email.tenants.resources.list.listTenantResources(
            AmazonSESContracts.API.V2.Email.Tenants.Resources.List.Request.ListTenantResources(tenantName: tenantName, filter: filter, pageSize: pageSize, nextToken: nextToken)
        )
    }
}
