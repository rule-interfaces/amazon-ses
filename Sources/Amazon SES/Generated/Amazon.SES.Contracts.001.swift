public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Identity.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func disassociateEmailIdentityCertificate(
                _ request: AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.Request.DisassociateEmailIdentityCertificate
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.DisassociateEmailIdentityCertificate: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/identity/certificates/delete"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.Request.DisassociateEmailIdentityCertificate.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisassociateEmailIdentityCertificate: Hashable, Sendable, JSON.Coded {
        @Named("EmailIdentity")
        public var emailIdentity: String
        @Named("FromAddress")
        public var fromAddress: String?

        public init(emailIdentity: String, fromAddress: String? = nil) {
            self.emailIdentity = emailIdentity
            self.fromAddress = fromAddress
        }
    }
}
