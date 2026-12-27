public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Resources.Tenants {
    public struct List: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Resources.Tenants {
    public var list: Amazon.SES.Path.V2.Email.Resources.Tenants.List { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Resources.Tenants.List {
    public func listResourceTenants(resourceArn: String, pageSize: Int32? = nil, nextToken: String? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListResourceTenantsResponse {
        try await self.contract.v2.email.resources.tenants.list.listResourceTenants(
            AmazonSESContracts.API.V2.Email.Resources.Tenants.List.Request.ListResourceTenants(resourceArn: resourceArn, pageSize: pageSize, nextToken: nextToken)
        )
    }
}
