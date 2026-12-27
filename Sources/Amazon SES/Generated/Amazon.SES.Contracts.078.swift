public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Resources.Tenants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func listResourceTenants(
                _ request: AmazonSESContracts.API.V2.Email.Resources.Tenants.List.Request.ListResourceTenants
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListResourceTenantsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Resources.Tenants.List: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Resources.Tenants.List.ListResourceTenants: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/resources/tenants/list"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Resources.Tenants.List.Request.ListResourceTenants.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Resources.Tenants.List {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Resources.Tenants.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourceTenants: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String
        @Named("PageSize")
        public var pageSize: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(resourceArn: String, pageSize: Int32? = nil, nextToken: String? = nil) {
            self.resourceArn = resourceArn
            self.pageSize = pageSize
            self.nextToken = nextToken
        }
    }
}
