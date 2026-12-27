import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteMultiRegionEndpointResponse: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.SES.DeleteMultiRegionEndpointResponse.Status?

        public init(status: Amazon.SES.DeleteMultiRegionEndpointResponse.Status? = nil) {
            self.status = status
        }
    }
}

extension Amazon.SES.DeleteMultiRegionEndpointResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATING": .creating
            case "READY": .ready
            case "FAILED": .failed
            case "DELETING": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creating: "CREATING"
        case .ready: "READY"
        case .failed: "FAILED"
        case .deleting: "DELETING"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DeleteMultiRegionEndpointResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case ready
        case failed
        case deleting
        case other(String)
    }
}
