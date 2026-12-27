import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetReputationEntityResponse: Hashable, Sendable, JSON.Coded {
        @Named("ReputationEntity")
        public var reputationEntity: Amazon.SES.ReputationEntity?

        public init(reputationEntity: Amazon.SES.ReputationEntity? = nil) {
            self.reputationEntity = reputationEntity
        }
    }
}
