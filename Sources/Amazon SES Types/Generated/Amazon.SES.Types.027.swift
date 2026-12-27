import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topic: Hashable, Sendable, JSON.Coded {
        @Named("TopicName")
        public var topicName: String
        @Named("DisplayName")
        public var displayName: String
        @Named("DefaultSubscriptionStatus")
        public var defaultSubscriptionStatus: Amazon.SES.Topic.DefaultSubscriptionStatus
        @Named("Description")
        public var description: String?
        @Named("SubscriptionManagement")
        public var subscriptionManagement: Amazon.SES.Topic.SubscriptionManagement?

        public init(
            topicName: String,
            displayName: String,
            defaultSubscriptionStatus: Amazon.SES.Topic.DefaultSubscriptionStatus,
            description: String? = nil,
            subscriptionManagement: Amazon.SES.Topic.SubscriptionManagement? = nil
        ) {
            self.topicName = topicName
            self.displayName = displayName
            self.defaultSubscriptionStatus = defaultSubscriptionStatus
            self.description = description
            self.subscriptionManagement = subscriptionManagement
        }
    }
}

extension Amazon.SES.Topic.DefaultSubscriptionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPT_IN": .optIn
            case "OPT_OUT": .optOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optIn: "OPT_IN"
        case .optOut: "OPT_OUT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.Topic.SubscriptionManagement {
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

extension Amazon.SES.Topic {
    public enum DefaultSubscriptionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}

extension Amazon.SES.Topic {
    public enum SubscriptionManagement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
