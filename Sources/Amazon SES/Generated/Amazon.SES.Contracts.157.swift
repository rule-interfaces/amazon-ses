public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Reputation {
    public struct ReputationEntityReference: Sendable {
        package let contract: AmazonSESContracts.API
        package let reputationEntityType: String
        package let reputationEntityReference: String
    }
}

extension Amazon.SES.Path.V2.Email.Reputation {
    public func reputationEntityReference(_ reputationEntityType: String, _ reputationEntityReference: String) -> Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference {
        .init(contract: contract, reputationEntityType: reputationEntityType, reputationEntityReference: reputationEntityReference)
    }
}

extension Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference {
    public func getReputationEntity() async throws(Amazon.SES.Failure) -> Amazon.SES.GetReputationEntityResponse {
        try await self.contract.v2.email.reputation.entities.getReputationEntity(reputationEntityType: self.reputationEntityType, reputationEntityReference: self.reputationEntityReference)
    }
}
