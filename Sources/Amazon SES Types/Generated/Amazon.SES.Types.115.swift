import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageThreading: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.SES.MessageThreading.Status?
        @Named("ReplyToLocalPartPrefix")
        public var replyToLocalPartPrefix: String?
        @Named("ReplyToDisplayName")
        public var replyToDisplayName: String?
        @Named("ReplyRuleSetArn")
        public var replyRuleSetArn: String?

        public init(status: Amazon.SES.MessageThreading.Status? = nil, replyToLocalPartPrefix: String? = nil, replyToDisplayName: String? = nil, replyRuleSetArn: String? = nil) {
            self.status = status
            self.replyToLocalPartPrefix = replyToLocalPartPrefix
            self.replyToDisplayName = replyToDisplayName
            self.replyRuleSetArn = replyRuleSetArn
        }
    }
}

extension Amazon.SES.MessageThreading.Status {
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

extension Amazon.SES.MessageThreading {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
