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
    public struct OutboundEmails: OutboundEmails.Interface, Sendable {
        public protocol Interface {
            func sendEmail(_ request: AmazonSESContracts.API.V2.Email.OutboundEmails.Request.SendEmail) async throws(Amazon.SES.Failure) -> Amazon.SES.SendEmailResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.OutboundEmails: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.OutboundEmails.SendEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/outbound-emails"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.OutboundEmails.Request.SendEmail.self)
    }
}

extension AmazonSESContracts.API.V2.Email.OutboundEmails {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.OutboundEmails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendEmail: Hashable, Sendable, JSON.Coded {
        @Named("Content")
        public var content: Amazon.SES.EmailContent
        @Named("FromEmailAddress")
        public var fromEmailAddress: String?
        @Named("FromEmailAddressIdentityArn")
        public var fromEmailAddressIdentityArn: String?
        @Named("Destination")
        public var destination: Amazon.SES.Destination?
        @Named("ReplyToAddresses")
        public var replyToAddresses: [String]?
        @Named("FeedbackForwardingEmailAddress")
        public var feedbackForwardingEmailAddress: String?
        @Named("FeedbackForwardingEmailAddressIdentityArn")
        public var feedbackForwardingEmailAddressIdentityArn: String?
        @Named("EmailTags")
        public var emailTags: [Amazon.SES.MessageTag]?
        @Named("ConfigurationSetName")
        public var configurationSetName: String?
        @Named("EndpointId")
        public var endpointId: String?
        @Named("TenantName")
        public var tenantName: String?
        @Named("ListManagementOptions")
        public var listManagementOptions: Amazon.SES.ListManagementOptions?
        @Named("ConfigurationOverrides")
        public var configurationOverrides: Amazon.SES.ConfigurationOverrides?

        public init(
            content: Amazon.SES.EmailContent,
            fromEmailAddress: String? = nil,
            fromEmailAddressIdentityArn: String? = nil,
            destination: Amazon.SES.Destination? = nil,
            replyToAddresses: [String]? = nil,
            feedbackForwardingEmailAddress: String? = nil,
            feedbackForwardingEmailAddressIdentityArn: String? = nil,
            emailTags: [Amazon.SES.MessageTag]? = nil,
            configurationSetName: String? = nil,
            endpointId: String? = nil,
            tenantName: String? = nil,
            listManagementOptions: Amazon.SES.ListManagementOptions? = nil,
            configurationOverrides: Amazon.SES.ConfigurationOverrides? = nil
        ) {
            self.content = content
            self.fromEmailAddress = fromEmailAddress
            self.fromEmailAddressIdentityArn = fromEmailAddressIdentityArn
            self.destination = destination
            self.replyToAddresses = replyToAddresses
            self.feedbackForwardingEmailAddress = feedbackForwardingEmailAddress
            self.feedbackForwardingEmailAddressIdentityArn = feedbackForwardingEmailAddressIdentityArn
            self.emailTags = emailTags
            self.configurationSetName = configurationSetName
            self.endpointId = endpointId
            self.tenantName = tenantName
            self.listManagementOptions = listManagementOptions
            self.configurationOverrides = configurationOverrides
        }
    }
}
