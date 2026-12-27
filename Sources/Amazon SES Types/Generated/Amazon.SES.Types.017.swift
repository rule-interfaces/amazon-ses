import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionOptions: Hashable, Sendable, JSON.Coded {
        @Named("SuppressedReasons")
        public var suppressedReasons: [Amazon.SES.SuppressionOptions.SuppressedReasons]?
        @Named("SuppressionScope")
        public var suppressionScope: Amazon.SES.SuppressionOptions.SuppressionScope?
        @Named("ValidationOptions")
        public var validationOptions: Amazon.SES.SuppressionValidationOptions?

        public init(
            suppressedReasons: [Amazon.SES.SuppressionOptions.SuppressedReasons]? = nil,
            suppressionScope: Amazon.SES.SuppressionOptions.SuppressionScope? = nil,
            validationOptions: Amazon.SES.SuppressionValidationOptions? = nil
        ) {
            self.suppressedReasons = suppressedReasons
            self.suppressionScope = suppressionScope
            self.validationOptions = validationOptions
        }
    }
}

extension Amazon.SES.SuppressionOptions.SuppressedReasons {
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

extension Amazon.SES.SuppressionOptions.SuppressionScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT": .account
            case "TENANT": .tenant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "ACCOUNT"
        case .tenant: "TENANT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.SuppressionOptions {
    public enum SuppressedReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case other(String)
    }
}

extension Amazon.SES.SuppressionOptions {
    public enum SuppressionScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case tenant
        case other(String)
    }
}
