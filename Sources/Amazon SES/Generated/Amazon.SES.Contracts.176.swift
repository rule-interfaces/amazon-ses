public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public struct DeliveryOptions: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public var deliveryOptions: Amazon.SES.Path.V2.Email.ConfigurationSet.DeliveryOptions { .init(contract: contract, configurationSetName: configurationSetName) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet.DeliveryOptions {
    public func putConfigurationSetDeliveryOptions(
        tlsPolicy: AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.TlsPolicy? = nil,
        sendingPoolName: String? = nil,
        maxDeliverySeconds: Int64? = nil,
        sharedPoolDeliveryMode: AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.SharedPoolDeliveryMode? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.deliveryOptions.putConfigurationSetDeliveryOptions(
            configurationSetName: self.configurationSetName,
            AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions(
                tlsPolicy: tlsPolicy,
                sendingPoolName: sendingPoolName,
                maxDeliverySeconds: maxDeliverySeconds,
                sharedPoolDeliveryMode: sharedPoolDeliveryMode
            )
        )
    }
}
