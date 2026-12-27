import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthVital: Hashable, Sendable, JSON.Coded {
        @Named("VitalName")
        public var vitalName: Amazon.SES.HealthVital.VitalName
        @Named("Status")
        public var status: Amazon.SES.HealthVital.Status
        @Named("Issues")
        public var issues: [Amazon.SES.HealthIssue]
        @Named("Reason")
        public var reason: Amazon.SES.HealthVital.Reason?
        @Named("Score")
        public var score: Int32?
        @Named("MaxScore")
        public var maxScore: Int32?

        public init(
            vitalName: Amazon.SES.HealthVital.VitalName,
            status: Amazon.SES.HealthVital.Status,
            issues: [Amazon.SES.HealthIssue],
            reason: Amazon.SES.HealthVital.Reason? = nil,
            score: Int32? = nil,
            maxScore: Int32? = nil
        ) {
            self.vitalName = vitalName
            self.status = status
            self.issues = issues
            self.reason = reason
            self.score = score
            self.maxScore = maxScore
        }
    }
}

extension Amazon.SES.HealthVital.VitalName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "READINESS": .readiness
            case "DELIVERY": .delivery
            case "ENGAGEMENT": .engagement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readiness: "READINESS"
        case .delivery: "DELIVERY"
        case .engagement: "ENGAGEMENT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.HealthVital.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HEALTHY": .healthy
            case "INFO": .info
            case "WARNING": .warning
            case "INSUFFICIENT_DATA": .insufficientData
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .healthy: "HEALTHY"
        case .info: "INFO"
        case .warning: "WARNING"
        case .insufficientData: "INSUFFICIENT_DATA"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.HealthVital.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "STALE": .stale
            case "NOT_APPLICABLE": .notApplicable
            case "PROBATION": .probation
            case "SHUTDOWN": .shutdown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .stale: "STALE"
        case .notApplicable: "NOT_APPLICABLE"
        case .probation: "PROBATION"
        case .shutdown: "SHUTDOWN"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.HealthVital {
    public enum VitalName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readiness
        case delivery
        case engagement
        case other(String)
    }
}

extension Amazon.SES.HealthVital {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthy
        case info
        case warning
        case insufficientData
        case disabled
        case other(String)
    }
}

extension Amazon.SES.HealthVital {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case stale
        case notApplicable
        case probation
        case shutdown
        case other(String)
    }
}
