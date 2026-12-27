public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Identity {
    public struct Certificates: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Identity {
    public var certificates: Amazon.SES.Path.V2.Email.Identity.Certificates { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Identity.Certificates {
    public func associateEmailIdentityCertificate(emailIdentity: String, certificateArn: String, fromAddress: String? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.identity.certificates.associateEmailIdentityCertificate(
            AmazonSESContracts.API.V2.Email.Identity.Certificates.Request.AssociateEmailIdentityCertificate(emailIdentity: emailIdentity, certificateArn: certificateArn, fromAddress: fromAddress)
        )
    }
}
