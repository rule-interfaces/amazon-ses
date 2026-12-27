import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAddressValidation: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.SES.EmailAddressValidation.Status
        @Named("ConfidenceVerdictThreshold")
        public var confidenceVerdictThreshold: Amazon.SES.EmailAddressValidation.ConfidenceVerdictThreshold?

        public init(status: Amazon.SES.EmailAddressValidation.Status, confidenceVerdictThreshold: Amazon.SES.EmailAddressValidation.ConfidenceVerdictThreshold? = nil) {
            self.status = status
            self.confidenceVerdictThreshold = confidenceVerdictThreshold
        }
    }
}

extension Amazon.SES.EmailAddressValidation.Status {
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

extension Amazon.SES.EmailAddressValidation.ConfidenceVerdictThreshold {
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

extension Amazon.SES.EmailAddressValidation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Amazon.SES.EmailAddressValidation {
    public enum ConfidenceVerdictThreshold: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case medium
        case high
        case managed
        case other(String)
    }
}
