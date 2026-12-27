public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct EmailAddressInsights: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var emailAddressInsights: Amazon.SES.Path.V2.Email.EmailAddressInsights { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.EmailAddressInsights {
    public func getEmailAddressInsights(emailAddress: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetEmailAddressInsightsResponse {
        try await self.contract.v2.email.emailAddressInsights.getEmailAddressInsights(AmazonSESContracts.API.V2.Email.EmailAddressInsights.Request.GetEmailAddressInsights(emailAddress: emailAddress))
    }
}
