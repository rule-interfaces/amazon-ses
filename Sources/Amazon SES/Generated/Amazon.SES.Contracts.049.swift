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
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            var resources: AmazonSESContracts.API.V2.Email.Tenants.Resources { get }
            var delete: AmazonSESContracts.API.V2.Email.Tenants.Delete { get }
            var get: AmazonSESContracts.API.V2.Email.Tenants.Get { get }
            var list: AmazonSESContracts.API.V2.Email.Tenants.List { get }
            func createTenant(_ request: AmazonSESContracts.API.V2.Email.Tenants.Request.CreateTenant) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateTenantResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Tenants.CreateTenant: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/tenants"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Tenants.Request.CreateTenant.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Tenants.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTenant: Hashable, Sendable, JSON.Coded {
        @Named("TenantName")
        public var tenantName: String
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?
        @Named("SuppressionAttributes")
        public var suppressionAttributes: Amazon.SES.TenantSuppressionAttributes?

        public init(tenantName: String, tags: [Amazon.SES.Tag]? = nil, suppressionAttributes: Amazon.SES.TenantSuppressionAttributes? = nil) {
            self.tenantName = tenantName
            self.tags = tags
            self.suppressionAttributes = suppressionAttributes
        }
    }
}
