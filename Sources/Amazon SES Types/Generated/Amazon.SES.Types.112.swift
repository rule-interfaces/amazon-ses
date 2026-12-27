import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionConditionThreshold: Hashable, Sendable, JSON.Coded {
        @Named("ConditionThresholdEnabled")
        public var conditionThresholdEnabled: Amazon.SES.SuppressionConditionThreshold.ConditionThresholdEnabled
        @Named("OverallConfidenceThreshold")
        public var overallConfidenceThreshold: Amazon.SES.SuppressionConfidenceThreshold?

        public init(conditionThresholdEnabled: Amazon.SES.SuppressionConditionThreshold.ConditionThresholdEnabled, overallConfidenceThreshold: Amazon.SES.SuppressionConfidenceThreshold? = nil) {
            self.conditionThresholdEnabled = conditionThresholdEnabled
            self.overallConfidenceThreshold = overallConfidenceThreshold
        }
    }
}

extension Amazon.SES.SuppressionConditionThreshold.ConditionThresholdEnabled {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.SuppressionConditionThreshold {
    public enum ConditionThresholdEnabled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
