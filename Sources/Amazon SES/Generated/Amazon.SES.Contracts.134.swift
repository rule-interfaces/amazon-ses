public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Suppression: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var suppression: Amazon.SES.Path.V2.Email.Suppression { .init(contract: contract) }
}
