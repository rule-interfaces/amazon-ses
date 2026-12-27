public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Reputation: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var reputation: Amazon.SES.Path.V2.Email.Reputation { .init(contract: contract) }
}
