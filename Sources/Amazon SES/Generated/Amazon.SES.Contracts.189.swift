public import Amazon_SES_Types
public import JSON

extension Amazon.SES.Path.V2.Email {
    public struct EmailIdentity: Sendable {
        package let contract: AmazonSESContracts.API
        package let emailIdentity: String
    }
}

extension Amazon.SES.Path.V2.Email {
    public func emailIdentity(_ emailIdentity: String) -> Amazon.SES.Path.V2.Email.EmailIdentity { .init(contract: contract, emailIdentity: emailIdentity) }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public func createDnsSetupUrl(
        dkim: JSON? = nil,
        mailFrom: JSON? = nil,
        dmarc: JSON? = nil,
        tracking: Amazon.SES.DnsSetupTracking? = nil,
        bimi: Amazon.SES.DnsSetupBimi? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateDnsSetupUrlResponse {
        try await self.contract.v2.email.identities.createDnsSetupUrl(
            emailIdentity: self.emailIdentity,
            AmazonSESContracts.API.V2.Email.Identities.Request.CreateDnsSetupUrl(dkim: dkim, mailFrom: mailFrom, dmarc: dmarc, tracking: tracking, bimi: bimi)
        )
    }

    public func getEmailIdentity() async throws(Amazon.SES.Failure) -> Amazon.SES.GetEmailIdentityResponse {
        try await self.contract.v2.email.identities.getEmailIdentity(emailIdentity: self.emailIdentity)
    }

    public func deleteEmailIdentity() async throws(Amazon.SES.Failure) { try await self.contract.v2.email.identities.deleteEmailIdentity(emailIdentity: self.emailIdentity) }
}
