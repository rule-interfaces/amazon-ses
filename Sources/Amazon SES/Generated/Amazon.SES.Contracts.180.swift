public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public struct TrackingOptions: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public var trackingOptions: Amazon.SES.Path.V2.Email.ConfigurationSet.TrackingOptions { .init(contract: contract, configurationSetName: configurationSetName) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet.TrackingOptions {
    public func putConfigurationSetTrackingOptions(
        customRedirectDomain: String? = nil,
        httpsPolicy: AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions.HttpsPolicy? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.trackingOptions.putConfigurationSetTrackingOptions(
            configurationSetName: self.configurationSetName,
            AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions(customRedirectDomain: customRedirectDomain, httpsPolicy: httpsPolicy)
        )
    }
}
