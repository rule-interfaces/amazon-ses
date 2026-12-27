public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Identities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MailFrom: MailFrom.Interface, Sendable {
        public protocol Interface {
            func putEmailIdentityMailFromAttributes(
                emailIdentity: String,
                _ request: AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.MailFrom: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Identities.MailFrom.PutEmailIdentityMailFromAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/identities"
        \.emailIdentity
        "mail-from"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.MailFrom {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutEmailIdentityMailFromAttributes: Hashable, Sendable, JSON.Coded {
        @Named("MailFromDomain")
        public var mailFromDomain: String?
        @Named("BehaviorOnMxFailure")
        public var behaviorOnMxFailure: AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes.BehaviorOnMxFailure?

        public init(mailFromDomain: String? = nil, behaviorOnMxFailure: AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes.BehaviorOnMxFailure? = nil) {
            self.mailFromDomain = mailFromDomain
            self.behaviorOnMxFailure = behaviorOnMxFailure
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes.BehaviorOnMxFailure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USE_DEFAULT_VALUE": .useDefaultValue
            case "REJECT_MESSAGE": .rejectMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .useDefaultValue: "USE_DEFAULT_VALUE"
        case .rejectMessage: "REJECT_MESSAGE"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes {
    public enum BehaviorOnMxFailure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case useDefaultValue
        case rejectMessage
        case other(String)
    }
}
