public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UpdateConfigurationSets: UpdateConfigurationSets.Interface, Sendable {
        public protocol Interface {
            func updateConfigurationSet(_ request: AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.Request.UpdateConfigurationSet) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.UpdateConfigurationSets: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.UpdateConfigurationSet: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/update-configuration-sets"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.Request.UpdateConfigurationSet.self)
    }
}

extension AmazonSESContracts.API.V2.Email.UpdateConfigurationSets {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateConfigurationSet: Hashable, Sendable, JSON.Coded {
        @Named("ConfigurationSetName")
        public var configurationSetName: String
        @Named("MessageSecurityOptions")
        public var messageSecurityOptions: Amazon.SES.MessageSecurityOptions?
        @Named("TrackingOptions")
        public var trackingOptions: Amazon.SES.TrackingOptions?
        @Named("ContactListOptions")
        public var contactListOptions: Amazon.SES.ContactListOptions?

        public init(
            configurationSetName: String,
            messageSecurityOptions: Amazon.SES.MessageSecurityOptions? = nil,
            trackingOptions: Amazon.SES.TrackingOptions? = nil,
            contactListOptions: Amazon.SES.ContactListOptions? = nil
        ) {
            self.configurationSetName = configurationSetName
            self.messageSecurityOptions = messageSecurityOptions
            self.trackingOptions = trackingOptions
            self.contactListOptions = contactListOptions
        }
    }
}
