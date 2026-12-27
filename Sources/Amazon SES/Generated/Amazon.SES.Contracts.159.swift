public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference {
    public struct Policy: Sendable {
        package let contract: AmazonSESContracts.API
        package let reputationEntityType: String
        package let reputationEntityReference: String
    }
}

extension Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference {
    public var policy: Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.Policy {
        .init(contract: contract, reputationEntityType: reputationEntityType, reputationEntityReference: reputationEntityReference)
    }
}

extension Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.Policy {
    public func updateReputationEntityPolicy(reputationEntityPolicy: String) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.reputation.entities.policy.updateReputationEntityPolicy(
            reputationEntityType: self.reputationEntityType,
            reputationEntityReference: self.reputationEntityReference,
            AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.Request.UpdateReputationEntityPolicy(reputationEntityPolicy: reputationEntityPolicy)
        )
    }
}
