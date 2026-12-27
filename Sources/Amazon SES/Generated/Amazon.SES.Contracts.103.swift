public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct ConfigurationSets: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var configurationSets: Amazon.SES.Path.V2.Email.ConfigurationSets { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSets {
    public func createConfigurationSet(
        configurationSetName: String,
        trackingOptions: Amazon.SES.TrackingOptions? = nil,
        deliveryOptions: Amazon.SES.DeliveryOptions? = nil,
        reputationOptions: Amazon.SES.ReputationOptions? = nil,
        sendingOptions: Amazon.SES.SendingOptions? = nil,
        tags: [Amazon.SES.Tag]? = nil,
        suppressionOptions: Amazon.SES.SuppressionOptions? = nil,
        vdmOptions: Amazon.SES.VdmOptions? = nil,
        archivingOptions: Amazon.SES.ArchivingOptions? = nil,
        messageSecurityOptions: Amazon.SES.MessageSecurityOptions? = nil,
        contactListOptions: Amazon.SES.ContactListOptions? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.createConfigurationSet(
            AmazonSESContracts.API.V2.Email.ConfigurationSets.Request.CreateConfigurationSet(
                configurationSetName: configurationSetName,
                trackingOptions: trackingOptions,
                deliveryOptions: deliveryOptions,
                reputationOptions: reputationOptions,
                sendingOptions: sendingOptions,
                tags: tags,
                suppressionOptions: suppressionOptions,
                vdmOptions: vdmOptions,
                archivingOptions: archivingOptions,
                messageSecurityOptions: messageSecurityOptions,
                contactListOptions: contactListOptions
            )
        )
    }
}
