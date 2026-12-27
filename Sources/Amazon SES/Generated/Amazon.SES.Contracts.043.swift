public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Tenants.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func deleteTenantResourceAssociation(_ request: AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.Request.DeleteTenantResourceAssociation) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.DeleteTenantResourceAssociation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/tenants/resources/delete"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.Request.DeleteTenantResourceAssociation.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteTenantResourceAssociation: Hashable, Sendable, JSON.Coded {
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
