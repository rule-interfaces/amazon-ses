public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Account {
    public struct Suppression: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Account {
    public var suppression: Amazon.SES.Path.V2.Email.Account.Suppression { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Account.Suppression {
    public func putAccountSuppressionAttributes(
        suppressedReasons: [AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes.SuppressedReasons]? = nil,
        validationAttributes: Amazon.SES.SuppressionValidationAttributes? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.account.suppression.putAccountSuppressionAttributes(
            AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes(suppressedReasons: suppressedReasons, validationAttributes: validationAttributes)
        )
    }
}
