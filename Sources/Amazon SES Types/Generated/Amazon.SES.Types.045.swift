import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutEmailIdentityDkimSigningAttributesResponse: Hashable, Sendable, JSON.Coded {
        @Named("DkimStatus")
        public var dkimStatus: Amazon.SES.PutEmailIdentityDkimSigningAttributesResponse.DkimStatus?
        @Named("DkimTokens")
        public var dkimTokens: [String]?
        @Named("SigningHostedZone")
        public var signingHostedZone: String?

        public init(dkimStatus: Amazon.SES.PutEmailIdentityDkimSigningAttributesResponse.DkimStatus? = nil, dkimTokens: [String]? = nil, signingHostedZone: String? = nil) {
            self.dkimStatus = dkimStatus
            self.dkimTokens = dkimTokens
            self.signingHostedZone = signingHostedZone
        }
    }
}

extension Amazon.SES.PutEmailIdentityDkimSigningAttributesResponse.DkimStatus {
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

extension Amazon.SES.PutEmailIdentityDkimSigningAttributesResponse {
    public enum DkimStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case success
        case failed
        case temporaryFailure
        case notStarted
        case other(String)
    }
}
