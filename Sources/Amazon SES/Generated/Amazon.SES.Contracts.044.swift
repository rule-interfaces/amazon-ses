public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Tenants.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func listTenantResources(
                _ request: AmazonSESContracts.API.V2.Email.Tenants.Resources.List.Request.ListTenantResources
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListTenantResourcesResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.List: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.List.ListTenantResources: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/tenants/resources/list"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Tenants.Resources.List.Request.ListTenantResources.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.List {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTenantResources: Hashable, Sendable, JSON.Coded {
        @Named("TenantName")
        public var tenantName: String
        @Named("Filter")
        public var filter: [String: String]?
        @Named("PageSize")
        public var pageSize: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(tenantName: String, filter: [String: String]? = nil, pageSize: Int32? = nil, nextToken: String? = nil) {
            self.tenantName = tenantName
            self.filter = filter
            self.pageSize = pageSize
            self.nextToken = nextToken
        }
    }
}
