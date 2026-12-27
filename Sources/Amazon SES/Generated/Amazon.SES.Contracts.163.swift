public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Resources: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var resources: Amazon.SES.Path.V2.Email.Resources { .init(contract: contract) }
}
