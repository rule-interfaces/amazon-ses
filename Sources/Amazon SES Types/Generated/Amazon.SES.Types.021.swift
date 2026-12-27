import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConfigurationSetResponse: Hashable, Sendable, JSON.Coded {
        @Named("ConfigurationSetName")
        public var configurationSetName: String?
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
            configurationSetName: String? = nil,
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
