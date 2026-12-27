public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public struct Sending: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public var sending: Amazon.SES.Path.V2.Email.ConfigurationSet.Sending { .init(contract: contract, configurationSetName: configurationSetName) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet.Sending {
    public func putConfigurationSetSendingOptions(sendingEnabled: Bool? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.sending.putConfigurationSetSendingOptions(
            configurationSetName: self.configurationSetName,
            AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.Request.PutConfigurationSetSendingOptions(sendingEnabled: sendingEnabled)
        )
    }
}
