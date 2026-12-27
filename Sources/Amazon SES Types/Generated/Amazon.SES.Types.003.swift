import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchGetMetricDataResponse: Hashable, Sendable, JSON.Coded {
        @Named("Results")
        public var results: [Amazon.SES.MetricDataResult]?
        @Named("Errors")
        public var errors: [Amazon.SES.MetricDataError]?

        public init(results: [Amazon.SES.MetricDataResult]? = nil, errors: [Amazon.SES.MetricDataError]? = nil) {
            self.results = results
            self.errors = errors
        }
    }
}
