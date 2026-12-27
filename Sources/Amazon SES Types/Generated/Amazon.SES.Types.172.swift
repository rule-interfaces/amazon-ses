import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingConfigurationOverrides: Hashable, Sendable, JSON.Coded {
        @Named("OpenTrackingEnabled")
        public var openTrackingEnabled: Amazon.SES.TrackingConfigurationOverrides.OpenTrackingEnabled?
        @Named("ClickTrackingEnabled")
        public var clickTrackingEnabled: Amazon.SES.TrackingConfigurationOverrides.ClickTrackingEnabled?

        public init(
            openTrackingEnabled: Amazon.SES.TrackingConfigurationOverrides.OpenTrackingEnabled? = nil,
            clickTrackingEnabled: Amazon.SES.TrackingConfigurationOverrides.ClickTrackingEnabled? = nil
        ) {
            self.openTrackingEnabled = openTrackingEnabled
            self.clickTrackingEnabled = clickTrackingEnabled
        }
    }
}

extension Amazon.SES.TrackingConfigurationOverrides.OpenTrackingEnabled {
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

extension Amazon.SES.TrackingConfigurationOverrides.ClickTrackingEnabled {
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

extension Amazon.SES.TrackingConfigurationOverrides {
    public enum OpenTrackingEnabled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension Amazon.SES.TrackingConfigurationOverrides {
    public enum ClickTrackingEnabled: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
