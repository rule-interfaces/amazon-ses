public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public struct MailFrom: Sendable {
        package let contract: AmazonSESContracts.API
        package let emailIdentity: String
    }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public var mailFrom: Amazon.SES.Path.V2.Email.EmailIdentity.MailFrom { .init(contract: contract, emailIdentity: emailIdentity) }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity.MailFrom {
    public func putEmailIdentityMailFromAttributes(
        mailFromDomain: String? = nil,
        behaviorOnMxFailure: AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes.BehaviorOnMxFailure? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.identities.mailFrom.putEmailIdentityMailFromAttributes(
            emailIdentity: self.emailIdentity,
            AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes(mailFromDomain: mailFromDomain, behaviorOnMxFailure: behaviorOnMxFailure)
        )
    }
}
