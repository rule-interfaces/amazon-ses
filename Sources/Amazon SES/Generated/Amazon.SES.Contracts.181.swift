public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public struct VdmOptions: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public var vdmOptions: Amazon.SES.Path.V2.Email.ConfigurationSet.VdmOptions { .init(contract: contract, configurationSetName: configurationSetName) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet.VdmOptions {
    public func putConfigurationSetVdmOptions(vdmOptions: Amazon.SES.VdmOptions? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.vdmOptions.putConfigurationSetVdmOptions(
            configurationSetName: self.configurationSetName,
            AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.Request.PutConfigurationSetVdmOptions(vdmOptions: vdmOptions)
        )
    }
}
