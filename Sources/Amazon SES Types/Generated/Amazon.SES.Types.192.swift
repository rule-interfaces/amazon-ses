import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthIssue: Hashable, Sendable, JSON.Coded {
        @Named("Title")
        public var title: String
        @Named("Points")
        public var points: Int32
        @Named("RecommendationIds")
        public var recommendationIds: [String]

        public init(title: String, points: Int32, recommendationIds: [String]) {
            self.title = title
            self.points = points
            self.recommendationIds = recommendationIds
        }
    }
}
