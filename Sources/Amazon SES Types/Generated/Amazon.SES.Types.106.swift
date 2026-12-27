import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventDestination: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("MatchingEventTypes")
        public var matchingEventTypes: [Amazon.SES.EventDestination.MatchingEventTypes]
        @Named("Enabled")
        public var enabled: Bool?
        @Named("KinesisFirehoseDestination")
        public var kinesisFirehoseDestination: Amazon.SES.KinesisFirehoseDestination?
        @Named("CloudWatchDestination")
        public var cloudWatchDestination: Amazon.SES.CloudWatchDestination?
        @Named("SnsDestination")
        public var snsDestination: Amazon.SES.SnsDestination?
        @Named("EventBridgeDestination")
        public var eventBridgeDestination: Amazon.SES.EventBridgeDestination?
        @Named("PinpointDestination")
        public var pinpointDestination: Amazon.SES.PinpointDestination?

        public init(
            name: String,
            matchingEventTypes: [Amazon.SES.EventDestination.MatchingEventTypes],
            enabled: Bool? = nil,
            kinesisFirehoseDestination: Amazon.SES.KinesisFirehoseDestination? = nil,
            cloudWatchDestination: Amazon.SES.CloudWatchDestination? = nil,
            snsDestination: Amazon.SES.SnsDestination? = nil,
            eventBridgeDestination: Amazon.SES.EventBridgeDestination? = nil,
            pinpointDestination: Amazon.SES.PinpointDestination? = nil
        ) {
            self.name = name
            self.matchingEventTypes = matchingEventTypes
            self.enabled = enabled
            self.kinesisFirehoseDestination = kinesisFirehoseDestination
            self.cloudWatchDestination = cloudWatchDestination
            self.snsDestination = snsDestination
            self.eventBridgeDestination = eventBridgeDestination
            self.pinpointDestination = pinpointDestination
        }
    }
}

extension Amazon.SES.EventDestination.MatchingEventTypes {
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

extension Amazon.SES.EventDestination {
    public enum MatchingEventTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
