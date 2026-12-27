import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateImportJobResponse: Hashable, Sendable, JSON.Coded {
        @Named("JobId")
        public var jobId: String?

        public init(jobId: String? = nil) {
            self.jobId = jobId
        }
    }
}
