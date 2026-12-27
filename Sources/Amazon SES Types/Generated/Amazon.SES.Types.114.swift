import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardianOptions: Hashable, Sendable, JSON.Coded {
        @Named("OptimizedSharedDelivery")
        public var optimizedSharedDelivery: Amazon.SES.GuardianOptions.OptimizedSharedDelivery?

        public init(optimizedSharedDelivery: Amazon.SES.GuardianOptions.OptimizedSharedDelivery? = nil) {
            self.optimizedSharedDelivery = optimizedSharedDelivery
        }
    }
}

extension Amazon.SES.GuardianOptions.OptimizedSharedDelivery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.GuardianOptions {
    public enum OptimizedSharedDelivery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
