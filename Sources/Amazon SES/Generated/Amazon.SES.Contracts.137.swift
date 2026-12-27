public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Account: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var account: Amazon.SES.Path.V2.Email.Account { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Account {
    public func getAccount() async throws(Amazon.SES.Failure) -> Amazon.SES.GetAccountResponse { try await self.contract.v2.email.account.getAccount() }
}
