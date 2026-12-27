import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRecommendationEventsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Events")
        public var events: [Amazon.SES.RecommendationEvent]
        @Named("NextToken")
        public var nextToken: String?

        public init(events: [Amazon.SES.RecommendationEvent], nextToken: String? = nil) {
            self.events = events
            self.nextToken = nextToken
        }
    }
}
