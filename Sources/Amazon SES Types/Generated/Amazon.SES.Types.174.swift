import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportMetric: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: Amazon.SES.ExportMetric.Name?
        @Named("Aggregation")
        public var aggregation: Amazon.SES.ExportMetric.Aggregation?

        public init(name: Amazon.SES.ExportMetric.Name? = nil, aggregation: Amazon.SES.ExportMetric.Aggregation? = nil) {
            self.name = name
            self.aggregation = aggregation
        }
    }
}

extension Amazon.SES.ExportMetric.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEND": .send
            case "COMPLAINT": .complaint
            case "PERMANENT_BOUNCE": .permanentBounce
            case "TRANSIENT_BOUNCE": .transientBounce
            case "OPEN": .open
            case "CLICK": .click
            case "DELIVERY": .delivery
            case "DELIVERY_OPEN": .deliveryOpen
            case "DELIVERY_CLICK": .deliveryClick
            case "DELIVERY_COMPLAINT": .deliveryComplaint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "SEND"
        case .complaint: "COMPLAINT"
        case .permanentBounce: "PERMANENT_BOUNCE"
        case .transientBounce: "TRANSIENT_BOUNCE"
        case .open: "OPEN"
        case .click: "CLICK"
        case .delivery: "DELIVERY"
        case .deliveryOpen: "DELIVERY_OPEN"
        case .deliveryClick: "DELIVERY_CLICK"
        case .deliveryComplaint: "DELIVERY_COMPLAINT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ExportMetric.Aggregation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RATE": .rate
            case "VOLUME": .volume
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rate: "RATE"
        case .volume: "VOLUME"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ExportMetric {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case complaint
        case permanentBounce
        case transientBounce
        case open
        case click
        case delivery
        case deliveryOpen
        case deliveryClick
        case deliveryComplaint
        case other(String)
    }
}

extension Amazon.SES.ExportMetric {
    public enum Aggregation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rate
        case volume
        case other(String)
    }
}
