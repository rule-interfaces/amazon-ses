import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateMultiRegionEndpointResponse: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: Amazon.SES.CreateMultiRegionEndpointResponse.Status?
        @Named("EndpointId")
        public var endpointId: String?

        public init(status: Amazon.SES.CreateMultiRegionEndpointResponse.Status? = nil, endpointId: String? = nil) {
            self.status = status
            self.endpointId = endpointId
        }
    }
}

extension Amazon.SES.CreateMultiRegionEndpointResponse.Status {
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

extension Amazon.SES.CreateMultiRegionEndpointResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case ready
        case failed
        case deleting
        case other(String)
    }
}
