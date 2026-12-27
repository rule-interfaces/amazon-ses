public import Amazon_SES_Types

extension Amazon.SES.Path.V2 {
    public struct Email: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2 {
    public var email: Amazon.SES.Path.V2.Email { .init(contract: contract) }
}
