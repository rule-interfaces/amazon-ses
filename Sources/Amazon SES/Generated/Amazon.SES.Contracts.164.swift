public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Resources {
    public struct Tenants: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Resources {
    public var tenants: Amazon.SES.Path.V2.Email.Resources.Tenants { .init(contract: contract) }
}
