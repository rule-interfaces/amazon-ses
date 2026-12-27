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
    public struct OutboundCustomVerificationEmails: OutboundCustomVerificationEmails.Interface, Sendable {
        public protocol Interface {
            func sendCustomVerificationEmail(
                _ request: AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.Request.SendCustomVerificationEmail
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.SendCustomVerificationEmailResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.SendCustomVerificationEmail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/outbound-custom-verification-emails"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.Request.SendCustomVerificationEmail.self)
    }
}

extension AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendCustomVerificationEmail: Hashable, Sendable, JSON.Coded {
        @Named("EmailAddress")
        public var emailAddress: String
        @Named("TemplateName")
        public var templateName: String
        @Named("ConfigurationSetName")
        public var configurationSetName: String?

        public init(emailAddress: String, templateName: String, configurationSetName: String? = nil) {
            self.emailAddress = emailAddress
            self.templateName = templateName
            self.configurationSetName = configurationSetName
        }
    }
}
