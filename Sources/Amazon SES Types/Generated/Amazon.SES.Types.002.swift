import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetMetricDataQuery: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("Namespace")
        public let namespace: Amazon.SES.BatchGetMetricDataQuery.Namespace
        @Named("Metric")
        public var metric: Amazon.SES.BatchGetMetricDataQuery.Metric
        @Named("StartDate")
        public var startDate: Double
        @Named("EndDate")
        public var endDate: Double
        @Named("Dimensions")
        public var dimensions: [String: String]?

        public init(id: String, metric: Amazon.SES.BatchGetMetricDataQuery.Metric, startDate: Double, endDate: Double, dimensions: [String: String]? = nil) {
            self.id = id
            self.metric = metric
            self.startDate = startDate
            self.endDate = endDate
            self.dimensions = dimensions
            self.namespace = .vdm
        }

        private init(
            id: String,
            namespace: Amazon.SES.BatchGetMetricDataQuery.Namespace,
            metric: Amazon.SES.BatchGetMetricDataQuery.Metric,
            startDate: Double,
            endDate: Double,
            dimensions: [String: String]?
        ) {
            self.id = id
            self.namespace = namespace
            self.metric = metric
            self.startDate = startDate
            self.endDate = endDate
            self.dimensions = dimensions
        }
    }
}

extension Amazon.SES.BatchGetMetricDataQuery.Namespace {
    public var description: String { rawValue }
}

extension Amazon.SES.BatchGetMetricDataQuery.Metric {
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

extension Amazon.SES.BatchGetMetricDataQuery {
    public enum Namespace: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vdm = "VDM"
    }
}

extension Amazon.SES.BatchGetMetricDataQuery {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
