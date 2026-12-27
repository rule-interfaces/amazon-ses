public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Reputation {
    public struct Entities: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Reputation {
    public var entities: Amazon.SES.Path.V2.Email.Reputation.Entities { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Reputation.Entities {
    public func listReputationEntities(
        filter: [String: String]? = nil,
        nextToken: String? = nil,
        pageSize: Int32? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListReputationEntitiesResponse {
        try await self.contract.v2.email.reputation.entities.listReputationEntities(
            AmazonSESContracts.API.V2.Email.Reputation.Entities.Request.ListReputationEntities(filter: filter, nextToken: nextToken, pageSize: pageSize)
        )
    }
}
