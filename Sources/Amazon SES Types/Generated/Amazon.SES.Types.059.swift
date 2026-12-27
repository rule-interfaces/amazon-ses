import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetImportJobResponse: Hashable, Sendable, JSON.Coded {
        @Named("JobId")
        public var jobId: String?
        @Named("ImportDestination")
        public var importDestination: Amazon.SES.ImportDestination?
        @Named("ImportDataSource")
        public var importDataSource: Amazon.SES.ImportDataSource?
        @Named("FailureInfo")
        public var failureInfo: Amazon.SES.FailureInfo?
        @Named("JobStatus")
        public var jobStatus: Amazon.SES.GetImportJobResponse.JobStatus?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("CompletedTimestamp")
        public var completedTimestamp: Double?
        @Named("ProcessedRecordsCount")
        public var processedRecordsCount: Int32?
        @Named("FailedRecordsCount")
        public var failedRecordsCount: Int32?

        public init(
            jobId: String? = nil,
            importDestination: Amazon.SES.ImportDestination? = nil,
            importDataSource: Amazon.SES.ImportDataSource? = nil,
            failureInfo: Amazon.SES.FailureInfo? = nil,
            jobStatus: Amazon.SES.GetImportJobResponse.JobStatus? = nil,
            createdTimestamp: Double? = nil,
            completedTimestamp: Double? = nil,
            processedRecordsCount: Int32? = nil,
            failedRecordsCount: Int32? = nil
        ) {
            self.jobId = jobId
            self.importDestination = importDestination
            self.importDataSource = importDataSource
            self.failureInfo = failureInfo
            self.jobStatus = jobStatus
            self.createdTimestamp = createdTimestamp
            self.completedTimestamp = completedTimestamp
            self.processedRecordsCount = processedRecordsCount
            self.failedRecordsCount = failedRecordsCount
        }
    }
}

extension Amazon.SES.GetImportJobResponse.JobStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.GetImportJobResponse {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case processing
        case completed
        case failed
        case cancelled
        case other(String)
    }
}
