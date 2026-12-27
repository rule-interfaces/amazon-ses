public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct OutboundEmails: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var outboundEmails: Amazon.SES.Path.V2.Email.OutboundEmails { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.OutboundEmails {
    public func sendEmail(
        content: Amazon.SES.EmailContent,
        fromEmailAddress: String? = nil,
        fromEmailAddressIdentityArn: String? = nil,
        destination: Amazon.SES.Destination? = nil,
        replyToAddresses: [String]? = nil,
        feedbackForwardingEmailAddress: String? = nil,
        feedbackForwardingEmailAddressIdentityArn: String? = nil,
        emailTags: [Amazon.SES.MessageTag]? = nil,
        configurationSetName: String? = nil,
        endpointId: String? = nil,
        tenantName: String? = nil,
        listManagementOptions: Amazon.SES.ListManagementOptions? = nil,
        configurationOverrides: Amazon.SES.ConfigurationOverrides? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.SendEmailResponse {
        try await self.contract.v2.email.outboundEmails.sendEmail(
            AmazonSESContracts.API.V2.Email.OutboundEmails.Request.SendEmail(
                content: content,
                fromEmailAddress: fromEmailAddress,
                fromEmailAddressIdentityArn: fromEmailAddressIdentityArn,
                destination: destination,
                replyToAddresses: replyToAddresses,
                feedbackForwardingEmailAddress: feedbackForwardingEmailAddress,
                feedbackForwardingEmailAddressIdentityArn: feedbackForwardingEmailAddressIdentityArn,
                emailTags: emailTags,
                configurationSetName: configurationSetName,
                endpointId: endpointId,
                tenantName: tenantName,
                listManagementOptions: listManagementOptions,
                configurationOverrides: configurationOverrides
            )
        )
    }
}
