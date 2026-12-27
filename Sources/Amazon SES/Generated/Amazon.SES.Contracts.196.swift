public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public struct Policy: Sendable {
        package let contract: AmazonSESContracts.API
        package let emailIdentity: String
        package let policyName: String
    }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public func policy(_ policyName: String) -> Amazon.SES.Path.V2.Email.EmailIdentity.Policy { .init(contract: contract, emailIdentity: emailIdentity, policyName: policyName) }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity.Policy {
    public func createEmailIdentityPolicy(policy: String) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.identities.policies.createEmailIdentityPolicy(
            emailIdentity: self.emailIdentity,
            policyName: self.policyName,
            AmazonSESContracts.API.V2.Email.Identities.Policies.Request.CreateEmailIdentityPolicy(policy: policy)
        )
    }

    public func updateEmailIdentityPolicy(policy: String) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.identities.policies.updateEmailIdentityPolicy(
            emailIdentity: self.emailIdentity,
            policyName: self.policyName,
            AmazonSESContracts.API.V2.Email.Identities.Policies.Request.UpdateEmailIdentityPolicy(policy: policy)
        )
    }

    public func deleteEmailIdentityPolicy() async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.identities.policies.deleteEmailIdentityPolicy(emailIdentity: self.emailIdentity, policyName: self.policyName)
    }
}
