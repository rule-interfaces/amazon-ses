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
    public struct OutboundBulkEmails: OutboundBulkEmails.Interface, Sendable {
        public protocol Interface {
            func sendBulkEmail(_ request: AmazonSESContracts.API.V2.Email.OutboundBulkEmails.Request.SendBulkEmail) async throws(Amazon.SES.Failure) -> Amazon.SES.SendBulkEmailResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.OutboundBulkEmails: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.OutboundBulkEmails.SendBulkEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/outbound-bulk-emails"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.OutboundBulkEmails.Request.SendBulkEmail.self)
    }
}

extension AmazonSESContracts.API.V2.Email.OutboundBulkEmails {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.OutboundBulkEmails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendBulkEmail: Hashable, Sendable, JSON.Coded {
        @Named("DefaultContent")
        public var defaultContent: Amazon.SES.BulkEmailContent
        @Named("BulkEmailEntries")
        public var bulkEmailEntries: [Amazon.SES.BulkEmailEntry]
        @Named("FromEmailAddress")
        public var fromEmailAddress: String?
        @Named("FromEmailAddressIdentityArn")
        public var fromEmailAddressIdentityArn: String?
        @Named("ReplyToAddresses")
        public var replyToAddresses: [String]?
        @Named("FeedbackForwardingEmailAddress")
        public var feedbackForwardingEmailAddress: String?
        @Named("FeedbackForwardingEmailAddressIdentityArn")
        public var feedbackForwardingEmailAddressIdentityArn: String?
        @Named("DefaultEmailTags")
        public var defaultEmailTags: [Amazon.SES.MessageTag]?
        @Named("ConfigurationSetName")
        public var configurationSetName: String?
        @Named("EndpointId")
        public var endpointId: String?
        @Named("TenantName")
        public var tenantName: String?
        @Named("ConfigurationOverrides")
        public var configurationOverrides: Amazon.SES.ConfigurationOverrides?

        public init(
            defaultContent: Amazon.SES.BulkEmailContent,
            bulkEmailEntries: [Amazon.SES.BulkEmailEntry],
            fromEmailAddress: String? = nil,
            fromEmailAddressIdentityArn: String? = nil,
            replyToAddresses: [String]? = nil,
            feedbackForwardingEmailAddress: String? = nil,
            feedbackForwardingEmailAddressIdentityArn: String? = nil,
            defaultEmailTags: [Amazon.SES.MessageTag]? = nil,
            configurationSetName: String? = nil,
            endpointId: String? = nil,
            tenantName: String? = nil,
            configurationOverrides: Amazon.SES.ConfigurationOverrides? = nil
        ) {
            self.defaultContent = defaultContent
            self.bulkEmailEntries = bulkEmailEntries
            self.fromEmailAddress = fromEmailAddress
            self.fromEmailAddressIdentityArn = fromEmailAddressIdentityArn
            self.replyToAddresses = replyToAddresses
            self.feedbackForwardingEmailAddress = feedbackForwardingEmailAddress
            self.feedbackForwardingEmailAddressIdentityArn = feedbackForwardingEmailAddressIdentityArn
            self.defaultEmailTags = defaultEmailTags
            self.configurationSetName = configurationSetName
            self.endpointId = endpointId
            self.tenantName = tenantName
            self.configurationOverrides = configurationOverrides
        }
    }
}
