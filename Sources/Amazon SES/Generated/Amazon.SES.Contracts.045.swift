public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Tenants {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var delete: AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete { get }
            var list: AmazonSESContracts.API.V2.Email.Tenants.Resources.List { get }
            func createTenantResourceAssociation(_ request: AmazonSESContracts.API.V2.Email.Tenants.Resources.Request.CreateTenantResourceAssociation) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.CreateTenantResourceAssociation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/tenants/resources"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Tenants.Resources.Request.CreateTenantResourceAssociation.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTenantResourceAssociation: Hashable, Sendable, JSON.Coded {
        @Named("TenantName")
        public var tenantName: String
        @Named("ResourceArn")
        public var resourceArn: String

        public init(tenantName: String, resourceArn: String) {
            self.tenantName = tenantName
            self.resourceArn = resourceArn
        }
    }
}
