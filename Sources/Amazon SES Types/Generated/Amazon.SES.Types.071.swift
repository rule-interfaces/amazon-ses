import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSuppressedDestinationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("SuppressedDestinationSummaries")
        public var suppressedDestinationSummaries: [Amazon.SES.SuppressedDestinationSummary]?
        @Named("NextToken")
        public var nextToken: String?

        public init(suppressedDestinationSummaries: [Amazon.SES.SuppressedDestinationSummary]? = nil, nextToken: String? = nil) {
            self.suppressedDestinationSummaries = suppressedDestinationSummaries
            self.nextToken = nextToken
        }
    }
}
