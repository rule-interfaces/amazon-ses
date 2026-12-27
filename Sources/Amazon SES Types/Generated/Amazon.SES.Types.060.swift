import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMultiRegionEndpointsResponse: Hashable, Sendable, JSON.Coded {
        @Named("MultiRegionEndpoints")
        public var multiRegionEndpoints: [Amazon.SES.MultiRegionEndpoint]?
        @Named("NextToken")
        public var nextToken: String?

        public init(multiRegionEndpoints: [Amazon.SES.MultiRegionEndpoint]? = nil, nextToken: String? = nil) {
            self.multiRegionEndpoints = multiRegionEndpoints
            self.nextToken = nextToken
        }
    }
}
