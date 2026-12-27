public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public struct SuppressionOptions: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public var suppressionOptions: Amazon.SES.Path.V2.Email.ConfigurationSet.SuppressionOptions { .init(contract: contract, configurationSetName: configurationSetName) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet.SuppressionOptions {
    public func putConfigurationSetSuppressionOptions(
        suppressionScope: AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressionScope? = nil,
        suppressedReasons: [AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressedReasons]? = nil,
        validationOptions: Amazon.SES.SuppressionValidationOptions? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.suppressionOptions.putConfigurationSetSuppressionOptions(
            configurationSetName: self.configurationSetName,
            AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions(
                suppressionScope: suppressionScope,
                suppressedReasons: suppressedReasons,
                validationOptions: validationOptions
            )
        )
    }
}
