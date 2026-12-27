import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusRecord: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.SES.StatusRecord.Status?
        @Named("Cause")
        public var cause: String?
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?

        public init(status: Amazon.SES.StatusRecord.Status? = nil, cause: String? = nil, lastUpdatedTimestamp: Double? = nil) {
            self.status = status
            self.cause = cause
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
        }
    }
}

extension Amazon.SES.StatusRecord.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "REINSTATED": .reinstated
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .reinstated: "REINSTATED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.StatusRecord {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case reinstated
        case disabled
        case other(String)
    }
}
