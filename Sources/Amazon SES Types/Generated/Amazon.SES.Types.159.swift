import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DedicatedIp: Hashable, Sendable, JSON.Coded {
        @Named("Ip")
        public var ip: String
        @Named("WarmupStatus")
        public var warmupStatus: Amazon.SES.DedicatedIp.WarmupStatus
        @Named("WarmupPercentage")
        public var warmupPercentage: Int32
        @Named("PoolName")
        public var poolName: String?

        public init(ip: String, warmupStatus: Amazon.SES.DedicatedIp.WarmupStatus, warmupPercentage: Int32, poolName: String? = nil) {
            self.ip = ip
            self.warmupStatus = warmupStatus
            self.warmupPercentage = warmupPercentage
            self.poolName = poolName
        }
    }
}

extension Amazon.SES.DedicatedIp.WarmupStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "DONE": .done
            case "NOT_APPLICABLE": .notApplicable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .done: "DONE"
        case .notApplicable: "NOT_APPLICABLE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DedicatedIp {
    public enum WarmupStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case done
        case notApplicable
        case other(String)
    }
}
