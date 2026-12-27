public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public struct ArchivingOptions: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public var archivingOptions: Amazon.SES.Path.V2.Email.ConfigurationSet.ArchivingOptions { .init(contract: contract, configurationSetName: configurationSetName) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet.ArchivingOptions {
    public func putConfigurationSetArchivingOptions(archiveArn: String? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.archivingOptions.putConfigurationSetArchivingOptions(
            configurationSetName: self.configurationSetName,
            AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.Request.PutConfigurationSetArchivingOptions(archiveArn: archiveArn)
        )
    }
}
