import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListImportJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("ImportJobs")
        public var importJobs: [Amazon.SES.ImportJobSummary]?
        @Named("NextToken")
        public var nextToken: String?

        public init(importJobs: [Amazon.SES.ImportJobSummary]? = nil, nextToken: String? = nil) {
            self.importJobs = importJobs
            self.nextToken = nextToken
        }
    }
}
