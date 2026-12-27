public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PricingAttributes: PricingAttributes.Interface, Sendable {
        public protocol Interface {
            func putAccountPricingAttributes(_ request: AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.PricingAttributes: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Account.PricingAttributes.PutAccountPricingAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/account/pricing-attributes"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Account.PricingAttributes {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAccountPricingAttributes: Hashable, Sendable, JSON.Coded {
        @Named("Plan")
        public var plan: AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes.Plan

        public init(plan: AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes.Plan) {
            self.plan = plan
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes.Plan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "ESSENTIALS": .essentials
            case "PRO": .pro
            case "ENTERPRISE": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .essentials: "ESSENTIALS"
        case .pro: "PRO"
        case .enterprise: "ENTERPRISE"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes {
    public enum Plan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case essentials
        case pro
        case enterprise
        case other(String)
    }
}
