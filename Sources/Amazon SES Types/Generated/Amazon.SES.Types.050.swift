import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEmailIdentityResponse: Hashable, Sendable, JSON.Coded {
        @Named("IdentityType")
        public var identityType: Amazon.SES.GetEmailIdentityResponse.IdentityType?
        @Named("FeedbackForwardingStatus")
        public var feedbackForwardingStatus: Bool?
        @Named("VerifiedForSendingStatus")
        public var verifiedForSendingStatus: Bool?
        @Named("DkimAttributes")
        public var dkimAttributes: Amazon.SES.DkimAttributes?
        @Named("MailFromAttributes")
        public var mailFromAttributes: Amazon.SES.MailFromAttributes?
        @Named("Policies")
        public var policies: [String: String]?
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?
        @Named("ConfigurationSetName")
        public var configurationSetName: String?
        @Named("VerificationStatus")
        public var verificationStatus: Amazon.SES.GetEmailIdentityResponse.VerificationStatus?
        @Named("VerificationInfo")
        public var verificationInfo: Amazon.SES.VerificationInfo?

        public init(
            identityType: Amazon.SES.GetEmailIdentityResponse.IdentityType? = nil,
            feedbackForwardingStatus: Bool? = nil,
            verifiedForSendingStatus: Bool? = nil,
            dkimAttributes: Amazon.SES.DkimAttributes? = nil,
            mailFromAttributes: Amazon.SES.MailFromAttributes? = nil,
            policies: [String: String]? = nil,
            tags: [Amazon.SES.Tag]? = nil,
            configurationSetName: String? = nil,
            verificationStatus: Amazon.SES.GetEmailIdentityResponse.VerificationStatus? = nil,
            verificationInfo: Amazon.SES.VerificationInfo? = nil
        ) {
            self.identityType = identityType
            self.feedbackForwardingStatus = feedbackForwardingStatus
            self.verifiedForSendingStatus = verifiedForSendingStatus
            self.dkimAttributes = dkimAttributes
            self.mailFromAttributes = mailFromAttributes
            self.policies = policies
            self.tags = tags
            self.configurationSetName = configurationSetName
            self.verificationStatus = verificationStatus
            self.verificationInfo = verificationInfo
        }
    }
}

extension Amazon.SES.GetEmailIdentityResponse.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL_ADDRESS": .emailAddress
            case "DOMAIN": .domain
            case "MANAGED_DOMAIN": .managedDomain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailAddress: "EMAIL_ADDRESS"
        case .domain: "DOMAIN"
        case .managedDomain: "MANAGED_DOMAIN"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.GetEmailIdentityResponse.VerificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "SUCCESS": .success
            case "FAILED": .failed
            case "TEMPORARY_FAILURE": .temporaryFailure
            case "NOT_STARTED": .notStarted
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
        case .notStarted: "NOT_STARTED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.GetEmailIdentityResponse {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case domain
        case managedDomain
        case other(String)
    }
}

extension Amazon.SES.GetEmailIdentityResponse {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case temporaryFailure
        case notStarted
        case other(String)
    }
}
