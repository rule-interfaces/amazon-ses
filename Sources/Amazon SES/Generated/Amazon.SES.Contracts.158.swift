public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference {
    public struct CustomerManagedStatus: Sendable {
        package let contract: AmazonSESContracts.API
        package let reputationEntityType: String
        package let reputationEntityReference: String
    }
}

extension Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference {
    public var customerManagedStatus: Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.CustomerManagedStatus {
        .init(contract: contract, reputationEntityType: reputationEntityType, reputationEntityReference: reputationEntityReference)
    }
}

extension Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.CustomerManagedStatus {
    public func updateReputationEntityCustomerManagedStatus(
        sendingStatus: AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus.SendingStatus
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.reputation.entities.customerManagedStatus.updateReputationEntityCustomerManagedStatus(
            reputationEntityType: self.reputationEntityType,
            reputationEntityReference: self.reputationEntityReference,
            AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus(sendingStatus: sendingStatus)
        )
    }
}
