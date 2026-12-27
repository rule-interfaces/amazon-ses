public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Tenant {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suppression: Suppression.Interface, Sendable {
        public protocol Interface {
            func putTenantSuppressionAttributes(_ request: AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenant.Suppression: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Tenant.Suppression.PutTenantSuppressionAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/tenant/suppression"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Tenant.Suppression {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutTenantSuppressionAttributes: Hashable, Sendable, JSON.Coded {
        @Named("TenantName")
        public var tenantName: String
        @Named("SuppressedReasons")
        public var suppressedReasons: [AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressedReasons]?
        @Named("SuppressionScope")
        public var suppressionScope: AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressionScope?

        public init(
            tenantName: String,
            suppressedReasons: [AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressedReasons]? = nil,
            suppressionScope: AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressionScope? = nil
        ) {
            self.tenantName = tenantName
            self.suppressedReasons = suppressedReasons
            self.suppressionScope = suppressionScope
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressedReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOUNCE": .bounce
            case "COMPLAINT": .complaint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bounce: "BOUNCE"
        case .complaint: "COMPLAINT"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressionScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT": .account
            case "TENANT": .tenant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "ACCOUNT"
        case .tenant: "TENANT"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes {
    public enum SuppressedReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes {
    public enum SuppressionScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case tenant
        case other(String)
    }
}
