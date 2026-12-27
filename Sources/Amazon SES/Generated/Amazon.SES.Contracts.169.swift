public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct OutboundBulkEmails: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var outboundBulkEmails: Amazon.SES.Path.V2.Email.OutboundBulkEmails { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.OutboundBulkEmails {
    public func sendBulkEmail(
        defaultContent: Amazon.SES.BulkEmailContent,
        bulkEmailEntries: [Amazon.SES.BulkEmailEntry],
        fromEmailAddress: String? = nil,
        fromEmailAddressIdentityArn: String? = nil,
        replyToAddresses: [String]? = nil,
        feedbackForwardingEmailAddress: String? = nil,
        feedbackForwardingEmailAddressIdentityArn: String? = nil,
        defaultEmailTags: [Amazon.SES.MessageTag]? = nil,
        configurationSetName: String? = nil,
        endpointId: String? = nil,
        tenantName: String? = nil,
        configurationOverrides: Amazon.SES.ConfigurationOverrides? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.SendBulkEmailResponse {
        try await self.contract.v2.email.outboundBulkEmails.sendBulkEmail(
            AmazonSESContracts.API.V2.Email.OutboundBulkEmails.Request.SendBulkEmail(
                defaultContent: defaultContent,
                bulkEmailEntries: bulkEmailEntries,
                fromEmailAddress: fromEmailAddress,
                fromEmailAddressIdentityArn: fromEmailAddressIdentityArn,
                replyToAddresses: replyToAddresses,
                feedbackForwardingEmailAddress: feedbackForwardingEmailAddress,
                feedbackForwardingEmailAddressIdentityArn: feedbackForwardingEmailAddressIdentityArn,
                defaultEmailTags: defaultEmailTags,
                configurationSetName: configurationSetName,
                endpointId: endpointId,
                tenantName: tenantName,
                configurationOverrides: configurationOverrides
            )
        )
    }
}
