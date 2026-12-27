import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressedDestination: Hashable, Sendable, JSON.Coded {
        @Named("EmailAddress")
        public var emailAddress: String
        @Named("Reason")
        public var reason: Amazon.SES.SuppressedDestination.Reason
        @Named("LastUpdateTime")
        public var lastUpdateTime: Double
        @Named("Attributes")
        public var attributes: Amazon.SES.SuppressedDestinationAttributes?
        @Named("TenantName")
        public var tenantName: String?

        public init(
            emailAddress: String,
            reason: Amazon.SES.SuppressedDestination.Reason,
            lastUpdateTime: Double,
            attributes: Amazon.SES.SuppressedDestinationAttributes? = nil,
            tenantName: String? = nil
        ) {
            self.emailAddress = emailAddress
            self.reason = reason
            self.lastUpdateTime = lastUpdateTime
            self.attributes = attributes
            self.tenantName = tenantName
        }
    }
}

extension Amazon.SES.SuppressedDestination.Reason {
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

extension Amazon.SES.SuppressedDestination {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case other(String)
    }
}
