public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public struct Feedback: Sendable {
        package let contract: AmazonSESContracts.API
        package let emailIdentity: String
    }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public var feedback: Amazon.SES.Path.V2.Email.EmailIdentity.Feedback { .init(contract: contract, emailIdentity: emailIdentity) }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity.Feedback {
    public func putEmailIdentityFeedbackAttributes(emailForwardingEnabled: Bool? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.identities.feedback.putEmailIdentityFeedbackAttributes(
            emailIdentity: self.emailIdentity,
            AmazonSESContracts.API.V2.Email.Identities.Feedback.Request.PutEmailIdentityFeedbackAttributes(emailForwardingEnabled: emailForwardingEnabled)
        )
    }
}
