public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public struct ConfigurationSet: Sendable {
        package let contract: AmazonSESContracts.API
        package let emailIdentity: String
    }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity {
    public var configurationSet: Amazon.SES.Path.V2.Email.EmailIdentity.ConfigurationSet { .init(contract: contract, emailIdentity: emailIdentity) }
}

extension Amazon.SES.Path.V2.Email.EmailIdentity.ConfigurationSet {
    public func putEmailIdentityConfigurationSetAttributes(configurationSetName: String? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.identities.configurationSet.putEmailIdentityConfigurationSetAttributes(
            emailIdentity: self.emailIdentity,
            AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.Request.PutEmailIdentityConfigurationSetAttributes(configurationSetName: configurationSetName)
        )
    }
}
