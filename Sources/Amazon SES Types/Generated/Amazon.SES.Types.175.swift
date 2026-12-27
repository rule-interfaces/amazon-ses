import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageInsightsFilters: Hashable, Sendable, JSON.Coded {
        @Named("FromEmailAddress")
        public var fromEmailAddress: [String]?
        @Named("Destination")
        public var destination: [String]?
        @Named("Subject")
        public var subject: [String]?
        @Named("Isp")
        public var isp: [String]?
        @Named("TenantName")
        public var tenantName: [String]?
        @Named("LastDeliveryEvent")
        public var lastDeliveryEvent: [Amazon.SES.MessageInsightsFilters.LastDeliveryEvent]?
        @Named("LastEngagementEvent")
        public var lastEngagementEvent: [Amazon.SES.MessageInsightsFilters.LastEngagementEvent]?

        public init(
            fromEmailAddress: [String]? = nil,
            destination: [String]? = nil,
            subject: [String]? = nil,
            isp: [String]? = nil,
            tenantName: [String]? = nil,
            lastDeliveryEvent: [Amazon.SES.MessageInsightsFilters.LastDeliveryEvent]? = nil,
            lastEngagementEvent: [Amazon.SES.MessageInsightsFilters.LastEngagementEvent]? = nil
        ) {
            self.fromEmailAddress = fromEmailAddress
            self.destination = destination
            self.subject = subject
            self.isp = isp
            self.tenantName = tenantName
            self.lastDeliveryEvent = lastDeliveryEvent
            self.lastEngagementEvent = lastEngagementEvent
        }
    }
}

extension Amazon.SES.MessageInsightsFilters.LastDeliveryEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SEND": .send
            case "DELIVERY": .delivery
            case "TRANSIENT_BOUNCE": .transientBounce
            case "PERMANENT_BOUNCE": .permanentBounce
            case "UNDETERMINED_BOUNCE": .undeterminedBounce
            case "COMPLAINT": .complaint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "SEND"
        case .delivery: "DELIVERY"
        case .transientBounce: "TRANSIENT_BOUNCE"
        case .permanentBounce: "PERMANENT_BOUNCE"
        case .undeterminedBounce: "UNDETERMINED_BOUNCE"
        case .complaint: "COMPLAINT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.MessageInsightsFilters.LastEngagementEvent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "CLICK": .click
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .click: "CLICK"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.MessageInsightsFilters {
    public enum LastDeliveryEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case delivery
        case transientBounce
        case permanentBounce
        case undeterminedBounce
        case complaint
        case other(String)
    }
}

extension Amazon.SES.MessageInsightsFilters {
    public enum LastEngagementEvent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case click
        case other(String)
    }
}

extension Amazon.SES.MessageInsightsFilters: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "fromEmailAddress": fromEmailAddress.map { _ in "hidden" } as Any,
                "destination": destination.map { _ in "hidden" } as Any,
                "subject": subject.map { _ in "hidden" } as Any,
                "isp": isp as Any,
                "tenantName": tenantName as Any,
                "lastDeliveryEvent": lastDeliveryEvent as Any,
                "lastEngagementEvent": lastEngagementEvent as Any,
            ],
            displayStyle: .struct
        )
    }
}
