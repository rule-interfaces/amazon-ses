import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConfigurationSetsResponse: Hashable, Sendable, JSON.Coded {
        @Named("ConfigurationSets")
        public var configurationSets: [String]?
        @Named("NextToken")
        public var nextToken: String?

        public init(configurationSets: [String]? = nil, nextToken: String? = nil) {
            self.configurationSets = configurationSets
            self.nextToken = nextToken
        }
    }
}
