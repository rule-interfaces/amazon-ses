public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct OutboundCustomVerificationEmails: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var outboundCustomVerificationEmails: Amazon.SES.Path.V2.Email.OutboundCustomVerificationEmails { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.OutboundCustomVerificationEmails {
    public func sendCustomVerificationEmail(
        emailAddress: String,
        templateName: String,
        configurationSetName: String? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.SendCustomVerificationEmailResponse {
        try await self.contract.v2.email.outboundCustomVerificationEmails.sendCustomVerificationEmail(
            AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.Request.SendCustomVerificationEmail(
                emailAddress: emailAddress,
                templateName: templateName,
                configurationSetName: configurationSetName
            )
        )
    }
}
