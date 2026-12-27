import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PricingAttributes: Hashable, Sendable, JSON.Coded {
        @Named("CurrentPlan")
        public var currentPlan: Amazon.SES.PricingAttributes.CurrentPlan?
        @Named("NextPlan")
        public var nextPlan: Amazon.SES.PricingAttributes.NextPlan?

        public init(currentPlan: Amazon.SES.PricingAttributes.CurrentPlan? = nil, nextPlan: Amazon.SES.PricingAttributes.NextPlan? = nil) {
            self.currentPlan = currentPlan
            self.nextPlan = nextPlan
        }
    }
}

extension Amazon.SES.PricingAttributes.CurrentPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "ESSENTIALS": .essentials
            case "PRO": .pro
            case "ENTERPRISE": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .essentials: "ESSENTIALS"
        case .pro: "PRO"
        case .enterprise: "ENTERPRISE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.PricingAttributes.NextPlan {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "ESSENTIALS": .essentials
            case "PRO": .pro
            case "ENTERPRISE": .enterprise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .essentials: "ESSENTIALS"
        case .pro: "PRO"
        case .enterprise: "ENTERPRISE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.PricingAttributes {
    public enum CurrentPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case essentials
        case pro
        case enterprise
        case other(String)
    }
}

extension Amazon.SES.PricingAttributes {
    public enum NextPlan: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case essentials
        case pro
        case enterprise
        case other(String)
    }
}
