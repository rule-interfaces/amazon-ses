public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Identity {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificates: Certificates.Interface, Sendable {
        public protocol Interface {
            var delete: AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete { get }
            var list: AmazonSESContracts.API.V2.Email.Identity.Certificates.List { get }
            func associateEmailIdentityCertificate(_ request: AmazonSESContracts.API.V2.Email.Identity.Certificates.Request.AssociateEmailIdentityCertificate) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.AssociateEmailIdentityCertificate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/identity/certificates"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identity.Certificates.Request.AssociateEmailIdentityCertificate.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssociateEmailIdentityCertificate: Hashable, Sendable, JSON.Coded {
        @Named("EmailIdentity")
        public var emailIdentity: String
        @Named("CertificateArn")
        public var certificateArn: String
        @Named("FromAddress")
        public var fromAddress: String?

        public init(emailIdentity: String, certificateArn: String, fromAddress: String? = nil) {
            self.emailIdentity = emailIdentity
            self.certificateArn = certificateArn
            self.fromAddress = fromAddress
        }
    }
}
