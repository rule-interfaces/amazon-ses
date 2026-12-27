import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryOptions: Hashable, Sendable, JSON.Coded {
        @Named("TlsPolicy")
        public var tlsPolicy: Amazon.SES.DeliveryOptions.TlsPolicy?
        @Named("SendingPoolName")
        public var sendingPoolName: String?
        @Named("MaxDeliverySeconds")
        public var maxDeliverySeconds: Int64?
        @Named("SharedPoolDeliveryMode")
        public var sharedPoolDeliveryMode: Amazon.SES.DeliveryOptions.SharedPoolDeliveryMode?

        public init(
            tlsPolicy: Amazon.SES.DeliveryOptions.TlsPolicy? = nil,
            sendingPoolName: String? = nil,
            maxDeliverySeconds: Int64? = nil,
            sharedPoolDeliveryMode: Amazon.SES.DeliveryOptions.SharedPoolDeliveryMode? = nil
        ) {
            self.tlsPolicy = tlsPolicy
            self.sendingPoolName = sendingPoolName
            self.maxDeliverySeconds = maxDeliverySeconds
            self.sharedPoolDeliveryMode = sharedPoolDeliveryMode
        }
    }
}

extension Amazon.SES.DeliveryOptions.TlsPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUIRE": .require
            case "OPTIONAL": .optional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .require: "REQUIRE"
        case .optional: "OPTIONAL"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DeliveryOptions.SharedPoolDeliveryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "REGIONAL": .regional
            case "ACCOUNT": .account
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .regional: "REGIONAL"
        case .account: "ACCOUNT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DeliveryOptions {
    public enum TlsPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case require
        case optional
        case other(String)
    }
}

extension Amazon.SES.DeliveryOptions {
    public enum SharedPoolDeliveryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case regional
        case account
        case other(String)
    }
}
