public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.ConfigurationSets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sending: Sending.Interface, Sendable {
        public protocol Interface {
            func putConfigurationSetSendingOptions(
                configurationSetName: String,
                _ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.Request.PutConfigurationSetSendingOptions
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.PutConfigurationSetSendingOptions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/configuration-sets"
        \.configurationSetName
        "sending"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.Request.PutConfigurationSetSendingOptions.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutConfigurationSetSendingOptions: Hashable, Sendable, JSON.Coded {
        @Named("SendingEnabled")
        public var sendingEnabled: Bool?

        public init(sendingEnabled: Bool? = nil) {
            self.sendingEnabled = sendingEnabled
        }
    }
}
