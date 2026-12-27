public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public struct EventDestinations: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public var eventDestinations: Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestinations { .init(contract: contract, configurationSetName: configurationSetName) }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestinations {
    public func getConfigurationSetEventDestinations() async throws(Amazon.SES.Failure) -> Amazon.SES.GetConfigurationSetEventDestinationsResponse {
        try await self.contract.v2.email.configurationSets.eventDestinations.getConfigurationSetEventDestinations(configurationSetName: self.configurationSetName)
    }

    public func createConfigurationSetEventDestination(eventDestinationName: String, eventDestination: Amazon.SES.EventDestinationDefinition) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.eventDestinations.createConfigurationSetEventDestination(
            configurationSetName: self.configurationSetName,
            AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request.CreateConfigurationSetEventDestination(
                eventDestinationName: eventDestinationName,
                eventDestination: eventDestination
            )
        )
    }
}
