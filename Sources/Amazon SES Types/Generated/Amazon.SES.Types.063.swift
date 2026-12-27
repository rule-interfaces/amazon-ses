import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMultiRegionEndpointResponse: Hashable, Sendable, JSON.Coded {
        @Named("EndpointName")
        public var endpointName: String?
        @Named("EndpointId")
        public var endpointId: String?
        @Named("Routes")
        public var routes: [Amazon.SES.Route]?
        @Named("Status")
        public var status: Amazon.SES.GetMultiRegionEndpointResponse.Status?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?

        public init(
            endpointName: String? = nil,
            endpointId: String? = nil,
            routes: [Amazon.SES.Route]? = nil,
            status: Amazon.SES.GetMultiRegionEndpointResponse.Status? = nil,
            createdTimestamp: Double? = nil,
            lastUpdatedTimestamp: Double? = nil
        ) {
            self.endpointName = endpointName
            self.endpointId = endpointId
            self.routes = routes
            self.status = status
            self.createdTimestamp = createdTimestamp
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
        }
    }
}

extension Amazon.SES.GetMultiRegionEndpointResponse.Status {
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

extension Amazon.SES.GetMultiRegionEndpointResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case ready
        case failed
        case deleting
        case other(String)
    }
}
