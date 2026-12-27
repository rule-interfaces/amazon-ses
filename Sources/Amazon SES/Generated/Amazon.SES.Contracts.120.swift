public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Identities: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var identities: Amazon.SES.Path.V2.Email.Identities { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Identities {
    public func createEmailIdentity(
        emailIdentity: String,
        tags: [Amazon.SES.Tag]? = nil,
        dkimSigningAttributes: Amazon.SES.DkimSigningAttributes? = nil,
        configurationSetName: String? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateEmailIdentityResponse {
        try await self.contract.v2.email.identities.createEmailIdentity(
            AmazonSESContracts.API.V2.Email.Identities.Request.CreateEmailIdentity(
                emailIdentity: emailIdentity,
                tags: tags,
                dkimSigningAttributes: dkimSigningAttributes,
                configurationSetName: configurationSetName
            )
        )
    }
}
