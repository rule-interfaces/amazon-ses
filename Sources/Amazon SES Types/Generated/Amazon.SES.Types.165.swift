import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailInsights: Hashable, Sendable, JSON.Coded {
        @Named("Destination")
        public var destination: String?
        @Named("Isp")
        public var isp: String?
        @Named("Events")
        public var events: [Amazon.SES.InsightsEvent]?

        public init(destination: String? = nil, isp: String? = nil, events: [Amazon.SES.InsightsEvent]? = nil) {
            self.destination = destination
            self.isp = isp
            self.events = events
        }
    }
}

extension Amazon.SES.EmailInsights: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "destination": destination.map { _ in "hidden" } as Any,
                "isp": isp as Any,
                "events": events as Any,
            ],
            displayStyle: .struct
        )
    }
}
