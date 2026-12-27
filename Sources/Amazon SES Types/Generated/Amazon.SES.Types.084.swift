import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReputationEntitiesResponse: Hashable, Sendable, JSON.Coded {
        @Named("ReputationEntities")
        public var reputationEntities: [Amazon.SES.ReputationEntity]?
        @Named("NextToken")
        public var nextToken: String?

        public init(reputationEntities: [Amazon.SES.ReputationEntity]? = nil, nextToken: String? = nil) {
            self.reputationEntities = reputationEntities
            self.nextToken = nextToken
        }
    }
}
