import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiRegionEndpoint: Hashable, Sendable, JSON.Coded {
        @Named("EndpointName")
        public var endpointName: String?
        @Named("Status")
        public var status: Amazon.SES.MultiRegionEndpoint.Status?
        @Named("EndpointId")
        public var endpointId: String?
        @Named("Regions")
        public var regions: [String]?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?

        public init(
            endpointName: String? = nil,
            status: Amazon.SES.MultiRegionEndpoint.Status? = nil,
            endpointId: String? = nil,
            regions: [String]? = nil,
            createdTimestamp: Double? = nil,
            lastUpdatedTimestamp: Double? = nil
        ) {
            self.endpointName = endpointName
            self.status = status
            self.endpointId = endpointId
            self.regions = regions
            self.createdTimestamp = createdTimestamp
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
        }
    }
}

extension Amazon.SES.MultiRegionEndpoint.Status {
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

extension Amazon.SES.MultiRegionEndpoint {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creating
        case ready
        case failed
        case deleting
        case other(String)
    }
}
