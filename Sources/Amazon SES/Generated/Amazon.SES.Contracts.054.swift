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
    public struct Delivery: Delivery.Interface, Sendable {
        public protocol Interface {
            func putAccountDeliveryAttributes(_ request: AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Delivery: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Account.Delivery.PutAccountDeliveryAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/account/delivery"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Delivery {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Account.Delivery.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAccountDeliveryAttributes: Hashable, Sendable, JSON.Coded {
        @Named("SharedPoolDeliveryMode")
        public var sharedPoolDeliveryMode: AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes.SharedPoolDeliveryMode

        public init(sharedPoolDeliveryMode: AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes.SharedPoolDeliveryMode) {
            self.sharedPoolDeliveryMode = sharedPoolDeliveryMode
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes.SharedPoolDeliveryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "REGIONAL": .regional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .regional: "REGIONAL"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes {
    public enum SharedPoolDeliveryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case regional
        case other(String)
    }
}
