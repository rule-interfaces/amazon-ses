public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public struct Dkim: Sendable {
        package let contract: AmazonSESContracts.API
        package let emailIdentity: String
    }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public var dkim: Amazon.SES.Path.V2.Email.EmailIdentity.Dkim { .init(contract: contract, emailIdentity: emailIdentity) }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity.Dkim {
    public func putEmailIdentityDkimAttributes(signingEnabled: Bool? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.identities.dkim.putEmailIdentityDkimAttributes(
            emailIdentity: self.emailIdentity,
            AmazonSESContracts.API.V2.Email.Identities.Dkim.Request.PutEmailIdentityDkimAttributes(signingEnabled: signingEnabled)
        )
    }
}
