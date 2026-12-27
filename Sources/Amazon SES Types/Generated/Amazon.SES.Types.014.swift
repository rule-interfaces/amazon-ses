import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReputationOptions: Hashable, Sendable, JSON.Coded {
        @Named("ReputationMetricsEnabled")
        public var reputationMetricsEnabled: Bool?
        @Named("LastFreshStart")
        public var lastFreshStart: Double?

        public init(reputationMetricsEnabled: Bool? = nil, lastFreshStart: Double? = nil) {
            self.reputationMetricsEnabled = reputationMetricsEnabled
            self.lastFreshStart = lastFreshStart
        }
    }
}
