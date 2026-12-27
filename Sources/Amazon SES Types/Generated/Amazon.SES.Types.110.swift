import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventBridgeDestination: Hashable, Sendable, JSON.Coded {
        @Named("EventBusArn")
        public var eventBusArn: String

        public init(eventBusArn: String) {
            self.eventBusArn = eventBusArn
        }
    }
}
