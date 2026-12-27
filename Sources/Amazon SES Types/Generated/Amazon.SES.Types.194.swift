import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsEvent: Hashable, Sendable, JSON.Coded {
        @Named("Timestamp")
        public var timestamp: Double?
        @Named("Type")
        public var type: Amazon.SES.InsightsEvent.TypeValue?
        @Named("Details")
        public var details: Amazon.SES.EventDetails?

        public init(timestamp: Double? = nil, type: Amazon.SES.InsightsEvent.TypeValue? = nil, details: Amazon.SES.EventDetails? = nil) {
            self.timestamp = timestamp
            self.type = type
            self.details = details
        }
    }
}

extension Amazon.SES.InsightsEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEND": .send
            case "REJECT": .reject
            case "BOUNCE": .bounce
            case "COMPLAINT": .complaint
            case "DELIVERY": .delivery
            case "OPEN": .open
            case "CLICK": .click
            case "RENDERING_FAILURE": .renderingFailure
            case "DELIVERY_DELAY": .deliveryDelay
            case "SUBSCRIPTION": .subscription
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "SEND"
        case .reject: "REJECT"
        case .bounce: "BOUNCE"
        case .complaint: "COMPLAINT"
        case .delivery: "DELIVERY"
        case .open: "OPEN"
        case .click: "CLICK"
        case .renderingFailure: "RENDERING_FAILURE"
        case .deliveryDelay: "DELIVERY_DELAY"
        case .subscription: "SUBSCRIPTION"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.InsightsEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case reject
        case bounce
        case complaint
        case delivery
        case open
        case click
        case renderingFailure
        case deliveryDelay
        case subscription
        case other(String)
    }
}
