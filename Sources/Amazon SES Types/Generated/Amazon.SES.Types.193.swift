import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationAction: Hashable, Sendable, JSON.Coded {
        @Named("Description")
        public var description: String
        @Named("ActionType")
        public var actionType: Amazon.SES.RecommendationAction.ActionType
        @Named("Status")
        public var status: Amazon.SES.RecommendationAction.Status
        @Named("Reversibility")
        public var reversibility: Amazon.SES.RecommendationAction.Reversibility?

        public init(
            description: String,
            actionType: Amazon.SES.RecommendationAction.ActionType,
            status: Amazon.SES.RecommendationAction.Status,
            reversibility: Amazon.SES.RecommendationAction.Reversibility? = nil
        ) {
            self.description = description
            self.actionType = actionType
            self.status = status
            self.reversibility = reversibility
        }
    }
}

extension Amazon.SES.RecommendationAction.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SES_MANAGED": .sesManaged
            case "CUSTOMER_MANAGED": .customerManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sesManaged: "SES_MANAGED"
        case .customerManaged: "CUSTOMER_MANAGED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.RecommendationAction.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "IN_PROGRESS": .inProgress
            case "SUCCESS": .success
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .inProgress: "IN_PROGRESS"
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.RecommendationAction.Reversibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REVERSIBLE": .reversible
            case "NOT_REVERSIBLE": .notReversible
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reversible: "REVERSIBLE"
        case .notReversible: "NOT_REVERSIBLE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.RecommendationAction {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sesManaged
        case customerManaged
        case other(String)
    }
}

extension Amazon.SES.RecommendationAction {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case inProgress
        case success
        case failed
        case other(String)
    }
}

extension Amazon.SES.RecommendationAction {
    public enum Reversibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reversible
        case notReversible
        case other(String)
    }
}
