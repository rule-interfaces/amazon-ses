public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct ListConfigurationSets: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var listConfigurationSets: Amazon.SES.Path.V2.Email.ListConfigurationSets { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.ListConfigurationSets {
    public func listConfigurationSets(filter: [String: String]? = nil, nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListConfigurationSetsResponse {
        try await self.contract.v2.email.listConfigurationSets.listConfigurationSets(
            AmazonSESContracts.API.V2.Email.ListConfigurationSets.Request.ListConfigurationSets(filter: filter, nextToken: nextToken, pageSize: pageSize)
        )
    }
}
