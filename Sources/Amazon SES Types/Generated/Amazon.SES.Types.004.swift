import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportDataSource: Hashable, Sendable, JSON.Coded {
        @Named("MetricsDataSource")
        public var metricsDataSource: Amazon.SES.MetricsDataSource?
        @Named("MessageInsightsDataSource")
        public var messageInsightsDataSource: Amazon.SES.MessageInsightsDataSource?

        public init(metricsDataSource: Amazon.SES.MetricsDataSource? = nil, messageInsightsDataSource: Amazon.SES.MessageInsightsDataSource? = nil) {
            self.metricsDataSource = metricsDataSource
            self.messageInsightsDataSource = messageInsightsDataSource
        }
    }
}
