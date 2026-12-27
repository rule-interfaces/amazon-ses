public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Metrics: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var metrics: Amazon.SES.Path.V2.Email.Metrics { .init(contract: contract) }
}
