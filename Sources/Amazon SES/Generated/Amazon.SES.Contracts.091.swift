public import Amazon_SES_Types

extension Amazon.SES {
    public struct Path: Sendable {
        package let contract: AmazonSESContracts.API

        public init(_ api: AmazonSESContracts.API) { contract = api }
    }
}
