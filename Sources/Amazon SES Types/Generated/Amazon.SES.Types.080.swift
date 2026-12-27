import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRecommendationResponse: Hashable, Sendable, JSON.Coded {
        @Named("Recommendation")
        public var recommendation: Amazon.SES.RecommendationDetails

        public init(recommendation: Amazon.SES.RecommendationDetails) {
            self.recommendation = recommendation
        }
    }
}
