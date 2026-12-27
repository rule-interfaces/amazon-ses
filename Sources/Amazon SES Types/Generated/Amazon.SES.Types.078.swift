import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetHealthResponse: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.SES.GetHealthResponse.Status
        @Named("Vitals")
        public var vitals: [Amazon.SES.HealthVital]
        @Named("Score")
        public var score: Int32?
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?

        public init(status: Amazon.SES.GetHealthResponse.Status, vitals: [Amazon.SES.HealthVital], score: Int32? = nil, lastUpdatedTimestamp: Double? = nil) {
            self.status = status
            self.vitals = vitals
            self.score = score
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
        }
    }
}

extension Amazon.SES.GetHealthResponse.Status {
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

extension Amazon.SES.GetHealthResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case healthy
        case info
        case warning
        case insufficientData
        case disabled
        case other(String)
    }
}
