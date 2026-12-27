import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricDataError: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String?
        @Named("Code")
        public var code: Amazon.SES.MetricDataError.Code?
        @Named("Message")
        public var message: String?

        public init(id: String? = nil, code: Amazon.SES.MetricDataError.Code? = nil, message: String? = nil) {
            self.id = id
            self.code = code
            self.message = message
        }
    }
}

extension Amazon.SES.MetricDataError.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INTERNAL_FAILURE": .internalFailure
            case "ACCESS_DENIED": .accessDenied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .internalFailure: "INTERNAL_FAILURE"
        case .accessDenied: "ACCESS_DENIED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.MetricDataError {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case internalFailure
        case accessDenied
        case other(String)
    }
}
