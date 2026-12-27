public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.ConfigurationSets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventDestinations: EventDestinations.Interface, Sendable {
        public protocol Interface {
            func getConfigurationSetEventDestinations(configurationSetName: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetConfigurationSetEventDestinationsResponse
            func createConfigurationSetEventDestination(
                configurationSetName: String,
                _ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request.CreateConfigurationSetEventDestination
            ) async throws(Amazon.SES.Failure)
            func updateConfigurationSetEventDestination(
                configurationSetName: String,
                eventDestinationName: String,
                _ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request.UpdateConfigurationSetEventDestination
            ) async throws(Amazon.SES.Failure)
            func deleteConfigurationSetEventDestination(configurationSetName: String, eventDestinationName: String) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.GetConfigurationSetEventDestinations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/configuration-sets"
        \.configurationSetName
        "event-destinations"
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.CreateConfigurationSetEventDestination: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/configuration-sets"
        \.configurationSetName
        "event-destinations"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request.CreateConfigurationSetEventDestination.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.UpdateConfigurationSetEventDestination: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/configuration-sets"
        \.configurationSetName
        "event-destinations"
        \.eventDestinationName
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request.UpdateConfigurationSetEventDestination.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.DeleteConfigurationSetEventDestination: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/configuration-sets"
        \.configurationSetName
        "event-destinations"
        \.eventDestinationName
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConfigurationSetEventDestination: Hashable, Sendable, JSON.Coded {
        @Named("EventDestinationName")
        public var eventDestinationName: String
        @Named("EventDestination")
        public var eventDestination: Amazon.SES.EventDestinationDefinition

        public init(eventDestinationName: String, eventDestination: Amazon.SES.EventDestinationDefinition) {
            self.eventDestinationName = eventDestinationName
            self.eventDestination = eventDestination
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConfigurationSetEventDestination: Hashable, Sendable, JSON.Coded {
        @Named("EventDestination")
        public var eventDestination: Amazon.SES.EventDestinationDefinition

        public init(eventDestination: Amazon.SES.EventDestinationDefinition) {
            self.eventDestination = eventDestination
        }
    }
}
