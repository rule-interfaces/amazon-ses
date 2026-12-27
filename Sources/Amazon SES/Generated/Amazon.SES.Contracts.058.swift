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
    public struct Suppression: Suppression.Interface, Sendable {
        public protocol Interface {
            func putAccountSuppressionAttributes(_ request: AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Suppression: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Account.Suppression.PutAccountSuppressionAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/account/suppression"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Suppression {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Account.Suppression.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAccountSuppressionAttributes: Hashable, Sendable, JSON.Coded {
        @Named("SuppressedReasons")
        public var suppressedReasons: [AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes.SuppressedReasons]?
        @Named("ValidationAttributes")
        public var validationAttributes: Amazon.SES.SuppressionValidationAttributes?

        public init(
            suppressedReasons: [AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes.SuppressedReasons]? = nil,
            validationAttributes: Amazon.SES.SuppressionValidationAttributes? = nil
        ) {
            self.suppressedReasons = suppressedReasons
            self.validationAttributes = validationAttributes
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes.SuppressedReasons {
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

extension AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes {
    public enum SuppressedReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case other(String)
    }
}
