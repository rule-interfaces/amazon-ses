import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DedicatedIpPool: Hashable, Sendable, JSON.Coded {
        @Named("PoolName")
        public var poolName: String
        @Named("ScalingMode")
        public var scalingMode: Amazon.SES.DedicatedIpPool.ScalingMode

        public init(poolName: String, scalingMode: Amazon.SES.DedicatedIpPool.ScalingMode) {
            self.poolName = poolName
            self.scalingMode = scalingMode
        }
    }
}

extension Amazon.SES.DedicatedIpPool.ScalingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "MANAGED": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .managed: "MANAGED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DedicatedIpPool {
    public enum ScalingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case managed
        case other(String)
    }
}
