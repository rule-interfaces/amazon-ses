public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.EmailIdentity.Dkim {
    public struct Signing: Sendable {
        package let contract: AmazonSESContracts.API
        package let emailIdentity: String
    }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity.Dkim {
    public var signing: Amazon.SES.Path.V2.Email.EmailIdentity.Dkim.Signing { .init(contract: contract, emailIdentity: emailIdentity) }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity.Dkim.Signing {
    public func putEmailIdentityDkimSigningAttributes(
        signingAttributesOrigin: AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing.Request.PutEmailIdentityDkimSigningAttributes.SigningAttributesOrigin,
        signingAttributes: Amazon.SES.DkimSigningAttributes? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.PutEmailIdentityDkimSigningAttributesResponse {
        try await self.contract.v2.email.identities.dkim.signing.putEmailIdentityDkimSigningAttributes(
            emailIdentity: self.emailIdentity,
            AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing.Request.PutEmailIdentityDkimSigningAttributes(
                signingAttributesOrigin: signingAttributesOrigin,
                signingAttributes: signingAttributes
            )
        )
    }
}
