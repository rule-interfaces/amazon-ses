public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Account {
    public struct Vdm: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Account {
    public var vdm: Amazon.SES.Path.V2.Email.Account.Vdm { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Account.Vdm {
    public func putAccountVdmAttributes(vdmAttributes: Amazon.SES.VdmAttributes) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.account.vdm.putAccountVdmAttributes(AmazonSESContracts.API.V2.Email.Account.Vdm.Request.PutAccountVdmAttributes(vdmAttributes: vdmAttributes))
    }
}
