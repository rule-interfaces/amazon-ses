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
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func deleteTenant(_ request: AmazonSESContracts.API.V2.Email.Tenants.Delete.Request.DeleteTenant) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Delete: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Tenants.Delete.DeleteTenant: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/tenants/delete"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Tenants.Delete.Request.DeleteTenant.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Delete {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Tenants.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteTenant: Hashable, Sendable, JSON.Coded {
        @Named("TenantName")
        public var tenantName: String

        public init(tenantName: String) {
            self.tenantName = tenantName
        }
    }
}
