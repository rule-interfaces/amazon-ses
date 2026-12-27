import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkEmailEntryResult: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.SES.BulkEmailEntryResult.Status?
        @Named("Error")
        public var error: String?
        @Named("MessageId")
        public var messageId: String?

        public init(status: Amazon.SES.BulkEmailEntryResult.Status? = nil, error: String? = nil, messageId: String? = nil) {
            self.status = status
            self.error = error
            self.messageId = messageId
        }
    }
}

extension Amazon.SES.BulkEmailEntryResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUCCESS": .success
            case "MESSAGE_REJECTED": .messageRejected
            case "MAIL_FROM_DOMAIN_NOT_VERIFIED": .mailFromDomainNotVerified
            case "CONFIGURATION_SET_NOT_FOUND": .configurationSetNotFound
            case "TEMPLATE_NOT_FOUND": .templateNotFound
            case "ACCOUNT_SUSPENDED": .accountSuspended
            case "ACCOUNT_THROTTLED": .accountThrottled
            case "ACCOUNT_DAILY_QUOTA_EXCEEDED": .accountDailyQuotaExceeded
            case "INVALID_SENDING_POOL_NAME": .invalidSendingPoolName
            case "ACCOUNT_SENDING_PAUSED": .accountSendingPaused
            case "CONFIGURATION_SET_SENDING_PAUSED": .configurationSetSendingPaused
            case "INVALID_PARAMETER": .invalidParameter
            case "TRANSIENT_FAILURE": .transientFailure
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "SUCCESS"
        case .messageRejected: "MESSAGE_REJECTED"
        case .mailFromDomainNotVerified: "MAIL_FROM_DOMAIN_NOT_VERIFIED"
        case .configurationSetNotFound: "CONFIGURATION_SET_NOT_FOUND"
        case .templateNotFound: "TEMPLATE_NOT_FOUND"
        case .accountSuspended: "ACCOUNT_SUSPENDED"
        case .accountThrottled: "ACCOUNT_THROTTLED"
        case .accountDailyQuotaExceeded: "ACCOUNT_DAILY_QUOTA_EXCEEDED"
        case .invalidSendingPoolName: "INVALID_SENDING_POOL_NAME"
        case .accountSendingPaused: "ACCOUNT_SENDING_PAUSED"
        case .configurationSetSendingPaused: "CONFIGURATION_SET_SENDING_PAUSED"
        case .invalidParameter: "INVALID_PARAMETER"
        case .transientFailure: "TRANSIENT_FAILURE"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.BulkEmailEntryResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case messageRejected
        case mailFromDomainNotVerified
        case configurationSetNotFound
        case templateNotFound
        case accountSuspended
        case accountThrottled
        case accountDailyQuotaExceeded
        case invalidSendingPoolName
        case accountSendingPaused
        case configurationSetSendingPaused
        case invalidParameter
        case transientFailure
        case failed
        case other(String)
    }
}
