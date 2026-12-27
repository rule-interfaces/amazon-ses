import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReviewDetails: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.SES.ReviewDetails.Status?
        @Named("CaseId")
        public var caseId: String?

        public init(status: Amazon.SES.ReviewDetails.Status? = nil, caseId: String? = nil) {
            self.status = status
            self.caseId = caseId
        }
    }
}

extension Amazon.SES.ReviewDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "FAILED": .failed
            case "GRANTED": .granted
            case "DENIED": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .failed: "FAILED"
        case .granted: "GRANTED"
        case .denied: "DENIED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ReviewDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case failed
        case granted
        case denied
        case other(String)
    }
}
