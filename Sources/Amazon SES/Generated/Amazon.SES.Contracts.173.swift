public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct ConfigurationSet: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
    }
}

extension Amazon.SES.Path.V2.Email {
    public func configurationSet(_ configurationSetName: String) -> Amazon.SES.Path.V2.Email.ConfigurationSet { .init(contract: contract, configurationSetName: configurationSetName) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public func getConfigurationSet() async throws(Amazon.SES.Failure) -> Amazon.SES.GetConfigurationSetResponse {
        try await self.contract.v2.email.configurationSets.getConfigurationSet(configurationSetName: self.configurationSetName)
    }

    public func deleteConfigurationSet() async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.deleteConfigurationSet(configurationSetName: self.configurationSetName)
    }
}
