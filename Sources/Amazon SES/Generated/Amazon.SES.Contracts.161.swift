public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct ListIdentities: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var listIdentities: Amazon.SES.Path.V2.Email.ListIdentities { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.ListIdentities {
    public func listEmailIdentities(filter: [String: String]? = nil, nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListEmailIdentitiesResponse {
        try await self.contract.v2.email.listIdentities.listEmailIdentities(
            AmazonSESContracts.API.V2.Email.ListIdentities.Request.ListEmailIdentities(filter: filter, nextToken: nextToken, pageSize: pageSize)
        )
    }
}
