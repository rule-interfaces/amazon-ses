import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAddressInsightsVerdict: Hashable, Sendable, JSON.Coded {
        @Named("ConfidenceVerdict")
        public var confidenceVerdict: Amazon.SES.EmailAddressInsightsVerdict.ConfidenceVerdict?

        public init(confidenceVerdict: Amazon.SES.EmailAddressInsightsVerdict.ConfidenceVerdict? = nil) {
            self.confidenceVerdict = confidenceVerdict
        }
    }
}

extension Amazon.SES.EmailAddressInsightsVerdict.ConfidenceVerdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOW": .low
            case "MEDIUM": .medium
            case "HIGH": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "LOW"
        case .medium: "MEDIUM"
        case .high: "HIGH"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.EmailAddressInsightsVerdict {
    public enum ConfidenceVerdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
