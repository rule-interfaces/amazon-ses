public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public struct EventDestination: Sendable {
        package let contract: AmazonSESContracts.API
        package let configurationSetName: String
        package let eventDestinationName: String
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet {
    public func eventDestination(_ eventDestinationName: String) -> Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestination {
        .init(contract: contract, configurationSetName: configurationSetName, eventDestinationName: eventDestinationName)
    }
}

extension Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestination {
    public func updateConfigurationSetEventDestination(eventDestination: Amazon.SES.EventDestinationDefinition) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.eventDestinations.updateConfigurationSetEventDestination(
            configurationSetName: self.configurationSetName,
            eventDestinationName: self.eventDestinationName,
            AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request.UpdateConfigurationSetEventDestination(eventDestination: eventDestination)
        )
    }

    public func deleteConfigurationSetEventDestination() async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.configurationSets.eventDestinations.deleteConfigurationSetEventDestination(
            configurationSetName: self.configurationSetName,
            eventDestinationName: self.eventDestinationName
        )
    }
}
