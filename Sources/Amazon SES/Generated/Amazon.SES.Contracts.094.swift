public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Identity: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var identity: Amazon.SES.Path.V2.Email.Identity { .init(contract: contract) }
}
