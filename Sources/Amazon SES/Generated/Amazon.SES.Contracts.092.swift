public import Amazon_SES_Types

extension Amazon.SES.Path {
    public struct V2: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path {
    public var v2: Amazon.SES.Path.V2 { .init(contract: contract) }
}
