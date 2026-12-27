import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetConfigurationSetEventDestinationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("EventDestinations")
        public var eventDestinations: [Amazon.SES.EventDestination]?

        public init(eventDestinations: [Amazon.SES.EventDestination]? = nil) {
            self.eventDestinations = eventDestinations
        }
    }
}
