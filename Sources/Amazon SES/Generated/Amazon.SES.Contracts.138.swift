public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Account {
    public struct DedicatedIps: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Account {
    public var dedicatedIps: Amazon.SES.Path.V2.Email.Account.DedicatedIps { .init(contract: contract) }
}
