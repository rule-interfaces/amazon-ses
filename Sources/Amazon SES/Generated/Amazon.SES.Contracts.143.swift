public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Account {
    public struct Sending: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Account {
    public var sending: Amazon.SES.Path.V2.Email.Account.Sending { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Account.Sending {
    public func putAccountSendingAttributes(sendingEnabled: Bool? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.account.sending.putAccountSendingAttributes(
            AmazonSESContracts.API.V2.Email.Account.Sending.Request.PutAccountSendingAttributes(sendingEnabled: sendingEnabled)
        )
    }
}
