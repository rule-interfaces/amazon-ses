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
    public struct ListIdentities: ListIdentities.Interface, Sendable {
        public protocol Interface {
            func listEmailIdentities(_ request: AmazonSESContracts.API.V2.Email.ListIdentities.Request.ListEmailIdentities) async throws(Amazon.SES.Failure) -> Amazon.SES.ListEmailIdentitiesResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ListIdentities: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ListIdentities.ListEmailIdentities: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/list-identities"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ListIdentities.Request.ListEmailIdentities.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ListIdentities {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ListIdentities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEmailIdentities: Hashable, Sendable, JSON.Coded {
        @Named("Filter")
        public var filter: [String: String]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(filter: [String: String]? = nil, nextToken: String? = nil, pageSize: Int32? = nil) {
            self.filter = filter
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}
