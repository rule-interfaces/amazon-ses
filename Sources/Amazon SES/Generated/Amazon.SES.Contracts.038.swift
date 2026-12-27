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
    public struct Identities: Identities.Interface, Sendable {
        public protocol Interface {
            var policies: AmazonSESContracts.API.V2.Email.Identities.Policies { get }
            var configurationSet: AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet { get }
            var dkim: AmazonSESContracts.API.V2.Email.Identities.Dkim { get }
            var feedback: AmazonSESContracts.API.V2.Email.Identities.Feedback { get }
            var mailFrom: AmazonSESContracts.API.V2.Email.Identities.MailFrom { get }
            func createDnsSetupUrl(
                emailIdentity: String,
                _ request: AmazonSESContracts.API.V2.Email.Identities.Request.CreateDnsSetupUrl
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateDnsSetupUrlResponse
            func createEmailIdentity(_ request: AmazonSESContracts.API.V2.Email.Identities.Request.CreateEmailIdentity) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateEmailIdentityResponse
            func getEmailIdentity(emailIdentity: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetEmailIdentityResponse
            func deleteEmailIdentity(emailIdentity: String) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Identities.CreateDnsSetupUrl: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/identities"
        \.emailIdentity
        "dns-setup-url"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identities.Request.CreateDnsSetupUrl.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.CreateEmailIdentity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/identities"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identities.Request.CreateEmailIdentity.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.GetEmailIdentity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/identities"
        \.emailIdentity
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.DeleteEmailIdentity: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/identities"
        \.emailIdentity
    }
}

extension AmazonSESContracts.API.V2.Email.Identities {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Identities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDnsSetupUrl: Hashable, Sendable, JSON.Coded {
        @Named("Dkim")
        public var dkim: JSON?
        @Named("MailFrom")
        public var mailFrom: JSON?
        @Named("Dmarc")
        public var dmarc: JSON?
        @Named("Tracking")
        public var tracking: Amazon.SES.DnsSetupTracking?
        @Named("Bimi")
        public var bimi: Amazon.SES.DnsSetupBimi?

        public init(dkim: JSON? = nil, mailFrom: JSON? = nil, dmarc: JSON? = nil, tracking: Amazon.SES.DnsSetupTracking? = nil, bimi: Amazon.SES.DnsSetupBimi? = nil) {
            self.dkim = dkim
            self.mailFrom = mailFrom
            self.dmarc = dmarc
            self.tracking = tracking
            self.bimi = bimi
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmailIdentity: Hashable, Sendable, JSON.Coded {
        @Named("EmailIdentity")
        public var emailIdentity: String
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?
        @Named("DkimSigningAttributes")
        public var dkimSigningAttributes: Amazon.SES.DkimSigningAttributes?
        @Named("ConfigurationSetName")
        public var configurationSetName: String?

        public init(emailIdentity: String, tags: [Amazon.SES.Tag]? = nil, dkimSigningAttributes: Amazon.SES.DkimSigningAttributes? = nil, configurationSetName: String? = nil) {
            self.emailIdentity = emailIdentity
            self.tags = tags
            self.dkimSigningAttributes = dkimSigningAttributes
            self.configurationSetName = configurationSetName
        }
    }
}
