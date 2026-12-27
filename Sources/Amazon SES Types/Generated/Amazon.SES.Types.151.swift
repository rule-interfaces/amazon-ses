import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressedDestinationSummary: Hashable, Sendable, JSON.Coded {
        @Named("EmailAddress")
        public var emailAddress: String
        @Named("Reason")
        public var reason: Amazon.SES.SuppressedDestinationSummary.Reason
        @Named("LastUpdateTime")
        public var lastUpdateTime: Double

        public init(emailAddress: String, reason: Amazon.SES.SuppressedDestinationSummary.Reason, lastUpdateTime: Double) {
            self.emailAddress = emailAddress
            self.reason = reason
            self.lastUpdateTime = lastUpdateTime
        }
    }
}

extension Amazon.SES.SuppressedDestinationSummary.Reason {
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

extension Amazon.SES.SuppressedDestinationSummary {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case other(String)
    }
}
