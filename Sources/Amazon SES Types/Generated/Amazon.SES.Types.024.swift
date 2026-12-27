import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopicPreference: Hashable, Sendable, JSON.Coded {
        @Named("TopicName")
        public var topicName: String
        @Named("SubscriptionStatus")
        public var subscriptionStatus: Amazon.SES.TopicPreference.SubscriptionStatus

        public init(topicName: String, subscriptionStatus: Amazon.SES.TopicPreference.SubscriptionStatus) {
            self.topicName = topicName
            self.subscriptionStatus = subscriptionStatus
        }
    }
}

extension Amazon.SES.TopicPreference.SubscriptionStatus {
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

extension Amazon.SES.TopicPreference {
    public enum SubscriptionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}
