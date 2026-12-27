import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardianAttributes: Hashable, Sendable, JSON.Coded {
        @Named("OptimizedSharedDelivery")
        public var optimizedSharedDelivery: Amazon.SES.GuardianAttributes.OptimizedSharedDelivery?
        @Named("ActionMode")
        public var actionMode: Amazon.SES.GuardianAttributes.ActionMode?

        public init(optimizedSharedDelivery: Amazon.SES.GuardianAttributes.OptimizedSharedDelivery? = nil, actionMode: Amazon.SES.GuardianAttributes.ActionMode? = nil) {
            self.optimizedSharedDelivery = optimizedSharedDelivery
            self.actionMode = actionMode
        }
    }
}

extension Amazon.SES.GuardianAttributes.OptimizedSharedDelivery {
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

extension Amazon.SES.GuardianAttributes.ActionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUAL": .manual
            case "AUTO": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "MANUAL"
        case .auto: "AUTO"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.GuardianAttributes {
    public enum OptimizedSharedDelivery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Amazon.SES.GuardianAttributes {
    public enum ActionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case auto
        case other(String)
    }
}
