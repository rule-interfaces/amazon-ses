public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public struct ReputationOptions: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public var reputationOptions: Amazon.SES.Path.V2.Email.ConfigurationSet.ReputationOptions { .init(contract: contract, configurationSetName: configurationSetName) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet.ReputationOptions {
    public func putConfigurationSetReputationOptions(reputationMetricsEnabled: Bool? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.reputationOptions.putConfigurationSetReputationOptions(
            configurationSetName: self.configurationSetName,
            AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.Request.PutConfigurationSetReputationOptions(reputationMetricsEnabled: reputationMetricsEnabled)
        )
    }
}
