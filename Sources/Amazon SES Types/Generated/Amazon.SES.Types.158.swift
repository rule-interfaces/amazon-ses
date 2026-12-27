import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryAttributes: Hashable, Sendable, JSON.Coded {
        @Named("SharedPoolDeliveryMode")
        public var sharedPoolDeliveryMode: Amazon.SES.DeliveryAttributes.SharedPoolDeliveryMode?

        public init(sharedPoolDeliveryMode: Amazon.SES.DeliveryAttributes.SharedPoolDeliveryMode? = nil) {
            self.sharedPoolDeliveryMode = sharedPoolDeliveryMode
        }
    }
}

extension Amazon.SES.DeliveryAttributes.SharedPoolDeliveryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "REGIONAL": .regional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .regional: "REGIONAL"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.DeliveryAttributes {
    public enum SharedPoolDeliveryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case regional
        case other(String)
    }
}
