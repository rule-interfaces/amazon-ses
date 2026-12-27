public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfigurationSets: ConfigurationSets.Interface, Sendable {
        public protocol Interface {
            var eventDestinations: AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations { get }
            var archivingOptions: AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions { get }
            var deliveryOptions: AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions { get }
            var reputationOptions: AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions { get }
            var sending: AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending { get }
            var suppressionOptions: AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions { get }
            var trackingOptions: AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions { get }
            var vdmOptions: AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions { get }
            func createConfigurationSet(_ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.Request.CreateConfigurationSet) async throws(Amazon.SES.Failure)
            func getConfigurationSet(configurationSetName: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetConfigurationSetResponse
            func deleteConfigurationSet(configurationSetName: String) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.CreateConfigurationSet: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/configuration-sets"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.Request.CreateConfigurationSet.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.GetConfigurationSet: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/configuration-sets"
        \.configurationSetName
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.DeleteConfigurationSet: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/configuration-sets"
        \.configurationSetName
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConfigurationSet: Hashable, Sendable, JSON.Coded {
        @Named("ConfigurationSetName")
        public var configurationSetName: String
        @Named("TrackingOptions")
        public var trackingOptions: Amazon.SES.TrackingOptions?
        @Named("DeliveryOptions")
        public var deliveryOptions: Amazon.SES.DeliveryOptions?
        @Named("ReputationOptions")
        public var reputationOptions: Amazon.SES.ReputationOptions?
        @Named("SendingOptions")
        public var sendingOptions: Amazon.SES.SendingOptions?
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?
        @Named("SuppressionOptions")
        public var suppressionOptions: Amazon.SES.SuppressionOptions?
        @Named("VdmOptions")
        public var vdmOptions: Amazon.SES.VdmOptions?
        @Named("ArchivingOptions")
        public var archivingOptions: Amazon.SES.ArchivingOptions?
        @Named("MessageSecurityOptions")
        public var messageSecurityOptions: Amazon.SES.MessageSecurityOptions?
        @Named("ContactListOptions")
        public var contactListOptions: Amazon.SES.ContactListOptions?

        public init(
            configurationSetName: String,
            trackingOptions: Amazon.SES.TrackingOptions? = nil,
            deliveryOptions: Amazon.SES.DeliveryOptions? = nil,
            reputationOptions: Amazon.SES.ReputationOptions? = nil,
            sendingOptions: Amazon.SES.SendingOptions? = nil,
            tags: [Amazon.SES.Tag]? = nil,
            suppressionOptions: Amazon.SES.SuppressionOptions? = nil,
            vdmOptions: Amazon.SES.VdmOptions? = nil,
            archivingOptions: Amazon.SES.ArchivingOptions? = nil,
            messageSecurityOptions: Amazon.SES.MessageSecurityOptions? = nil,
            contactListOptions: Amazon.SES.ContactListOptions? = nil
        ) {
            self.configurationSetName = configurationSetName
            self.trackingOptions = trackingOptions
            self.deliveryOptions = deliveryOptions
            self.reputationOptions = reputationOptions
            self.sendingOptions = sendingOptions
            self.tags = tags
            self.suppressionOptions = suppressionOptions
            self.vdmOptions = vdmOptions
            self.archivingOptions = archivingOptions
            self.messageSecurityOptions = messageSecurityOptions
            self.contactListOptions = contactListOptions
        }
    }
}
