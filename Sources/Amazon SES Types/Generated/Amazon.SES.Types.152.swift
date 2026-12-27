import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardAttributes: Hashable, Sendable, JSON.Coded {
        @Named("EngagementMetrics")
        public var engagementMetrics: Amazon.SES.DashboardAttributes.EngagementMetrics?

        public init(engagementMetrics: Amazon.SES.DashboardAttributes.EngagementMetrics? = nil) {
            self.engagementMetrics = engagementMetrics
        }
    }
}

extension Amazon.SES.DashboardAttributes.EngagementMetrics {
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

extension Amazon.SES.DashboardAttributes {
    public enum EngagementMetrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
