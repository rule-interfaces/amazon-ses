import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionAttributes: Hashable, Sendable, JSON.Coded {
        @Named("SuppressedReasons")
        public var suppressedReasons: [Amazon.SES.SuppressionAttributes.SuppressedReasons]?
        @Named("ValidationAttributes")
        public var validationAttributes: Amazon.SES.SuppressionValidationAttributes?

        public init(suppressedReasons: [Amazon.SES.SuppressionAttributes.SuppressedReasons]? = nil, validationAttributes: Amazon.SES.SuppressionValidationAttributes? = nil) {
            self.suppressedReasons = suppressedReasons
            self.validationAttributes = validationAttributes
        }
    }
}

extension Amazon.SES.SuppressionAttributes.SuppressedReasons {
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

extension Amazon.SES.SuppressionAttributes {
    public enum SuppressedReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case other(String)
    }
}
