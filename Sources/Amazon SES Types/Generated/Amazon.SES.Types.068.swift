import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantSuppressionAttributes: Hashable, Sendable, JSON.Coded {
        @Named("SuppressedReasons")
        public var suppressedReasons: [Amazon.SES.TenantSuppressionAttributes.SuppressedReasons]?
        @Named("SuppressionScope")
        public var suppressionScope: Amazon.SES.TenantSuppressionAttributes.SuppressionScope?

        public init(suppressedReasons: [Amazon.SES.TenantSuppressionAttributes.SuppressedReasons]? = nil, suppressionScope: Amazon.SES.TenantSuppressionAttributes.SuppressionScope? = nil) {
            self.suppressedReasons = suppressedReasons
            self.suppressionScope = suppressionScope
        }
    }
}

extension Amazon.SES.TenantSuppressionAttributes.SuppressedReasons {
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

extension Amazon.SES.TenantSuppressionAttributes.SuppressionScope {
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

extension Amazon.SES.TenantSuppressionAttributes {
    public enum SuppressedReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case other(String)
    }
}

extension Amazon.SES.TenantSuppressionAttributes {
    public enum SuppressionScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case tenant
        case other(String)
    }
}
