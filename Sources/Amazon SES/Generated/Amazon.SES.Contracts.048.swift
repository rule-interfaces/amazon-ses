public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Tenants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func listTenants(_ request: AmazonSESContracts.API.V2.Email.Tenants.List.Request.ListTenants) async throws(Amazon.SES.Failure) -> Amazon.SES.ListTenantsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.List: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Tenants.List.ListTenants: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/tenants/list"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Tenants.List.Request.ListTenants.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.List {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Tenants.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTenants: Hashable, Sendable, JSON.Coded {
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
