import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExportJobsResponse: Hashable, Sendable, JSON.Coded {
        @Named("ExportJobs")
        public var exportJobs: [Amazon.SES.ExportJobSummary]?
        @Named("NextToken")
        public var nextToken: String?

        public init(exportJobs: [Amazon.SES.ExportJobSummary]? = nil, nextToken: String? = nil) {
            self.exportJobs = exportJobs
            self.nextToken = nextToken
        }
    }
}
