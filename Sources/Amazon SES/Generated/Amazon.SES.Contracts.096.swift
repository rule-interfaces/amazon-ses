public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Identity.Certificates {
    public struct Delete: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Identity.Certificates {
    public var delete: Amazon.SES.Path.V2.Email.Identity.Certificates.Delete { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Identity.Certificates.Delete {
    public func disassociateEmailIdentityCertificate(emailIdentity: String, fromAddress: String? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.identity.certificates.delete.disassociateEmailIdentityCertificate(
            AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.Request.DisassociateEmailIdentityCertificate(emailIdentity: emailIdentity, fromAddress: fromAddress)
        )
    }
}
