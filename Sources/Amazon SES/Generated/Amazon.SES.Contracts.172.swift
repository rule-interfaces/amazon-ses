public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct UpdateConfigurationSets: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var updateConfigurationSets: Amazon.SES.Path.V2.Email.UpdateConfigurationSets { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.UpdateConfigurationSets {
    public func updateConfigurationSet(
        configurationSetName: String,
        messageSecurityOptions: Amazon.SES.MessageSecurityOptions? = nil,
        trackingOptions: Amazon.SES.TrackingOptions? = nil,
        contactListOptions: Amazon.SES.ContactListOptions? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.updateConfigurationSets.updateConfigurationSet(
            AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.Request.UpdateConfigurationSet(
                configurationSetName: configurationSetName,
                messageSecurityOptions: messageSecurityOptions,
                trackingOptions: trackingOptions,
                contactListOptions: contactListOptions
            )
        )
    }
}
