import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingOptions: Hashable, Sendable, JSON.Coded {
        @Named("CustomRedirectDomain")
        public var customRedirectDomain: String?
        @Named("HttpsPolicy")
        public var httpsPolicy: Amazon.SES.TrackingOptions.HttpsPolicy?
        @Named("MessageThreading")
        public var messageThreading: Amazon.SES.MessageThreading?

        public init(customRedirectDomain: String? = nil, httpsPolicy: Amazon.SES.TrackingOptions.HttpsPolicy? = nil, messageThreading: Amazon.SES.MessageThreading? = nil) {
            self.customRedirectDomain = customRedirectDomain
            self.httpsPolicy = httpsPolicy
            self.messageThreading = messageThreading
        }
    }
}

extension Amazon.SES.TrackingOptions.HttpsPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUIRE": .require
            case "REQUIRE_OPEN_ONLY": .requireOpenOnly
            case "OPTIONAL": .optional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .require: "REQUIRE"
        case .requireOpenOnly: "REQUIRE_OPEN_ONLY"
        case .optional: "OPTIONAL"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.TrackingOptions {
    public enum HttpsPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case require
        case requireOpenOnly
        case optional
        case other(String)
    }
}
