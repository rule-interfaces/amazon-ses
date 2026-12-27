import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationInfo: Hashable, Sendable, JSON.Coded {
        @Named("LastCheckedTimestamp")
        public var lastCheckedTimestamp: Double?
        @Named("LastSuccessTimestamp")
        public var lastSuccessTimestamp: Double?
        @Named("ErrorType")
        public var errorType: Amazon.SES.VerificationInfo.ErrorType?
        @Named("SOARecord")
        public var soaRecord: Amazon.SES.SOARecord?

        public init(lastCheckedTimestamp: Double? = nil, lastSuccessTimestamp: Double? = nil, errorType: Amazon.SES.VerificationInfo.ErrorType? = nil, soaRecord: Amazon.SES.SOARecord? = nil) {
            self.lastCheckedTimestamp = lastCheckedTimestamp
            self.lastSuccessTimestamp = lastSuccessTimestamp
            self.errorType = errorType
            self.soaRecord = soaRecord
        }
    }
}

extension Amazon.SES.VerificationInfo.ErrorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERVICE_ERROR": .serviceError
            case "DNS_SERVER_ERROR": .dnsServerError
            case "HOST_NOT_FOUND": .hostNotFound
            case "TYPE_NOT_FOUND": .typeNotFound
            case "INVALID_VALUE": .invalidValue
            case "REPLICATION_ACCESS_DENIED": .replicationAccessDenied
            case "REPLICATION_PRIMARY_NOT_FOUND": .replicationPrimaryNotFound
            case "REPLICATION_PRIMARY_BYO_DKIM_NOT_SUPPORTED": .replicationPrimaryByoDkimNotSupported
            case "REPLICATION_REPLICA_AS_PRIMARY_NOT_SUPPORTED": .replicationReplicaAsPrimaryNotSupported
            case "REPLICATION_PRIMARY_INVALID_REGION": .replicationPrimaryInvalidRegion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serviceError: "SERVICE_ERROR"
        case .dnsServerError: "DNS_SERVER_ERROR"
        case .hostNotFound: "HOST_NOT_FOUND"
        case .typeNotFound: "TYPE_NOT_FOUND"
        case .invalidValue: "INVALID_VALUE"
        case .replicationAccessDenied: "REPLICATION_ACCESS_DENIED"
        case .replicationPrimaryNotFound: "REPLICATION_PRIMARY_NOT_FOUND"
        case .replicationPrimaryByoDkimNotSupported: "REPLICATION_PRIMARY_BYO_DKIM_NOT_SUPPORTED"
        case .replicationReplicaAsPrimaryNotSupported: "REPLICATION_REPLICA_AS_PRIMARY_NOT_SUPPORTED"
        case .replicationPrimaryInvalidRegion: "REPLICATION_PRIMARY_INVALID_REGION"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.VerificationInfo {
    public enum ErrorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serviceError
        case dnsServerError
        case hostNotFound
        case typeNotFound
        case invalidValue
        case replicationAccessDenied
        case replicationPrimaryNotFound
        case replicationPrimaryByoDkimNotSupported
        case replicationReplicaAsPrimaryNotSupported
        case replicationPrimaryInvalidRegion
        case other(String)
    }
}
