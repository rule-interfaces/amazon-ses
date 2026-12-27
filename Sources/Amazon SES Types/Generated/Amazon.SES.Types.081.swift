import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRecommendationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Recommendations")
        public var recommendations: [Amazon.SES.Recommendation]?
        @Named("NextToken")
        public var nextToken: String?

        public init(recommendations: [Amazon.SES.Recommendation]? = nil, nextToken: String? = nil) {
            self.recommendations = recommendations
            self.nextToken = nextToken
        }
    }
}
