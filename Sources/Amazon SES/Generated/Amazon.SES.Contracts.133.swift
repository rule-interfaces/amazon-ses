public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Tenants {
    public struct List: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Tenants {
    public var list: Amazon.SES.Path.V2.Email.Tenants.List { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Tenants.List {
    public func listTenants(filter: [String: String]? = nil, nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListTenantsResponse {
        try await self.contract.v2.email.tenants.list.listTenants(AmazonSESContracts.API.V2.Email.Tenants.List.Request.ListTenants(filter: filter, nextToken: nextToken, pageSize: pageSize))
    }
}
