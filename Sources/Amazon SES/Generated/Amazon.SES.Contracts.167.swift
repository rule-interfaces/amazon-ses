public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Tenant: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var tenant: Amazon.SES.Path.V2.Email.Tenant { .init(contract: contract) }
}
