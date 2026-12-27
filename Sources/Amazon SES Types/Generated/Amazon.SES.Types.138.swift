import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailFromAttributes: Hashable, Sendable, JSON.Coded {
        @Named("MailFromDomain")
        public var mailFromDomain: String
        @Named("MailFromDomainStatus")
        public var mailFromDomainStatus: Amazon.SES.MailFromAttributes.MailFromDomainStatus
        @Named("BehaviorOnMxFailure")
        public var behaviorOnMxFailure: Amazon.SES.MailFromAttributes.BehaviorOnMxFailure

        public init(mailFromDomain: String, mailFromDomainStatus: Amazon.SES.MailFromAttributes.MailFromDomainStatus, behaviorOnMxFailure: Amazon.SES.MailFromAttributes.BehaviorOnMxFailure) {
            self.mailFromDomain = mailFromDomain
            self.mailFromDomainStatus = mailFromDomainStatus
            self.behaviorOnMxFailure = behaviorOnMxFailure
        }
    }
}

extension Amazon.SES.MailFromAttributes.MailFromDomainStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SUCCESS": .success
            case "FAILED": .failed
            case "TEMPORARY_FAILURE": .temporaryFailure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .temporaryFailure: "TEMPORARY_FAILURE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.MailFromAttributes.BehaviorOnMxFailure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "USE_DEFAULT_VALUE": .useDefaultValue
            case "REJECT_MESSAGE": .rejectMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .useDefaultValue: "USE_DEFAULT_VALUE"
        case .rejectMessage: "REJECT_MESSAGE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.MailFromAttributes {
    public enum MailFromDomainStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case temporaryFailure
        case other(String)
    }
}

extension Amazon.SES.MailFromAttributes {
    public enum BehaviorOnMxFailure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case useDefaultValue
        case rejectMessage
        case other(String)
    }
}
