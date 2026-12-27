public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Insights: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var insights: Amazon.SES.Path.V2.Email.Insights { .init(contract: contract) }
}
