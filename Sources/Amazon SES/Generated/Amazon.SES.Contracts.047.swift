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
    public struct Get: Get.Interface, Sendable {
        public protocol Interface {
            func getTenant(_ request: AmazonSESContracts.API.V2.Email.Tenants.Get.Request.GetTenant) async throws(Amazon.SES.Failure) -> Amazon.SES.GetTenantResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Get: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Tenants.Get.GetTenant: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/tenants/get"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Tenants.Get.Request.GetTenant.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tenants.Get {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Tenants.Get.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTenant: Hashable, Sendable, JSON.Coded {
        @Named("TenantName")
        public var tenantName: String

        public init(tenantName: String) {
            self.tenantName = tenantName
        }
    }
}
