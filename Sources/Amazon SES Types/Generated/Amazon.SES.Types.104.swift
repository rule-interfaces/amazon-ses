import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FailureInfo: Hashable, Sendable, JSON.Coded {
        @Named("FailedRecordsS3Url")
        public var failedRecordsS3Url: String?
        @Named("ErrorMessage")
        public var errorMessage: String?

        public init(failedRecordsS3Url: String? = nil, errorMessage: String? = nil) {
            self.failedRecordsS3Url = failedRecordsS3Url
            self.errorMessage = errorMessage
        }
    }
}
