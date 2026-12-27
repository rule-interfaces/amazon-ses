import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDedicatedIpPoolsResponse: Hashable, Sendable, JSON.Coded {
        @Named("DedicatedIpPools")
        public var dedicatedIpPools: [String]?
        @Named("NextToken")
        public var nextToken: String?

        public init(dedicatedIpPools: [String]? = nil, nextToken: String? = nil) {
            self.dedicatedIpPools = dedicatedIpPools
            self.nextToken = nextToken
        }
    }
}
