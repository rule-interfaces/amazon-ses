public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Identity.Certificates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func listEmailIdentityCertificates(
                _ request: AmazonSESContracts.API.V2.Email.Identity.Certificates.List.Request.ListEmailIdentityCertificates
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListEmailIdentityCertificatesResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.List: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.List.ListEmailIdentityCertificates: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/identity/certificates/list"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identity.Certificates.List.Request.ListEmailIdentityCertificates.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.List {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Identity.Certificates.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEmailIdentityCertificates: Hashable, Sendable, JSON.Coded {
        @Named("EmailIdentity")
        public var emailIdentity: String
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(emailIdentity: String, nextToken: String? = nil, pageSize: Int32? = nil) {
            self.emailIdentity = emailIdentity
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}
