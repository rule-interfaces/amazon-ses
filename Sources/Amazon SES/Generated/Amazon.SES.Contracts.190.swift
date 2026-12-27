public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public struct Policies: Sendable {
        package let contract: AmazonSESContracts.API
        package let emailIdentity: String
    }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public var policies: Amazon.SES.Path.V2.Email.EmailIdentity.Policies { .init(contract: contract, emailIdentity: emailIdentity) }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity.Policies {
    public func getEmailIdentityPolicies() async throws(Amazon.SES.Failure) -> Amazon.SES.GetEmailIdentityPoliciesResponse {
        try await self.contract.v2.email.identities.policies.getEmailIdentityPolicies(emailIdentity: self.emailIdentity)
    }
}
