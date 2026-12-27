import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionConfidenceThreshold: Hashable, Sendable, JSON.Coded {
        @Named("ConfidenceVerdictThreshold")
        public var confidenceVerdictThreshold: Amazon.SES.SuppressionConfidenceThreshold.ConfidenceVerdictThreshold

        public init(confidenceVerdictThreshold: Amazon.SES.SuppressionConfidenceThreshold.ConfidenceVerdictThreshold) {
            self.confidenceVerdictThreshold = confidenceVerdictThreshold
        }
    }
}

extension Amazon.SES.SuppressionConfidenceThreshold.ConfidenceVerdictThreshold {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MEDIUM": .medium
            case "HIGH": .high
            case "MANAGED": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .managed: "MANAGED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.SuppressionConfidenceThreshold {
    public enum ConfidenceVerdictThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case medium
        case high
        case managed
        case other(String)
    }
}
