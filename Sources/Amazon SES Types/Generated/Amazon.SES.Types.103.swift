import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageInsightsDataSource: Hashable, Sendable, JSON.Coded {
        @Named("StartDate")
        public var startDate: Double
        @Named("EndDate")
        public var endDate: Double
        @Named("Include")
        public var include: Amazon.SES.MessageInsightsFilters?
        @Named("Exclude")
        public var exclude: Amazon.SES.MessageInsightsFilters?
        @Named("MaxResults")
        public var maxResults: Int32?

        public init(startDate: Double, endDate: Double, include: Amazon.SES.MessageInsightsFilters? = nil, exclude: Amazon.SES.MessageInsightsFilters? = nil, maxResults: Int32? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.include = include
            self.exclude = exclude
            self.maxResults = maxResults
        }
    }
}
