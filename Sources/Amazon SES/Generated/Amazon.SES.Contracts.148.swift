public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Vdm: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var vdm: Amazon.SES.Path.V2.Email.Vdm { .init(contract: contract) }
}
