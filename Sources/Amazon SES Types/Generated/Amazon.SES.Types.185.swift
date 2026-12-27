import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSetupRecordsResult: Hashable, Sendable, JSON.Coded {
        @Named("Outcome")
        public var outcome: Amazon.SES.DnsSetupRecordsResult.Outcome
        @Named("Reason")
        public var reason: Amazon.SES.DnsSetupRecordsResult.Reason?

        public init(outcome: Amazon.SES.DnsSetupRecordsResult.Outcome, reason: Amazon.SES.DnsSetupRecordsResult.Reason? = nil) {
            self.outcome = outcome
            self.reason = reason
        }
    }
}

extension Amazon.SES.DnsSetupRecordsResult.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCLUDED": .included
            case "SKIPPED": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .included: "INCLUDED"
        case .skipped: "SKIPPED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DnsSetupRecordsResult.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXISTING_RECORD": .existingRecord
            case "CONFLICT": .conflict
            case "NOT_CONFIGURED": .notConfigured
            case "EXTERNAL_KEY": .externalKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .existingRecord: "EXISTING_RECORD"
        case .conflict: "CONFLICT"
        case .notConfigured: "NOT_CONFIGURED"
        case .externalKey: "EXTERNAL_KEY"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DnsSetupRecordsResult {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case included
        case skipped
        case other(String)
    }
}

extension Amazon.SES.DnsSetupRecordsResult {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case existingRecord
        case conflict
        case notConfigured
        case externalKey
        case other(String)
    }
}
