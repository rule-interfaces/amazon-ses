import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityInfo: Hashable, Sendable, JSON.Coded {
        @Named("IdentityType")
        public var identityType: Amazon.SES.IdentityInfo.IdentityType?
        @Named("IdentityName")
        public var identityName: String?
        @Named("SendingEnabled")
        public var sendingEnabled: Bool?
        @Named("VerificationStatus")
        public var verificationStatus: Amazon.SES.IdentityInfo.VerificationStatus?

        public init(
            identityType: Amazon.SES.IdentityInfo.IdentityType? = nil,
            identityName: String? = nil,
            sendingEnabled: Bool? = nil,
            verificationStatus: Amazon.SES.IdentityInfo.VerificationStatus? = nil
        ) {
            self.identityType = identityType
            self.identityName = identityName
            self.sendingEnabled = sendingEnabled
            self.verificationStatus = verificationStatus
        }
    }
}

extension Amazon.SES.IdentityInfo.IdentityType {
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

extension Amazon.SES.IdentityInfo.VerificationStatus {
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

extension Amazon.SES.IdentityInfo {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case domain
        case managedDomain
        case other(String)
    }
}

extension Amazon.SES.IdentityInfo {
    public enum VerificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case temporaryFailure
        case notStarted
        case other(String)
    }
}
