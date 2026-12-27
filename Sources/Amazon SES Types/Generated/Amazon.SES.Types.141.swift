import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportJobSummary: Hashable, Sendable, JSON.Coded {
        @Named("JobId")
        public var jobId: String?
        @Named("ImportDestination")
        public var importDestination: Amazon.SES.ImportDestination?
        @Named("JobStatus")
        public var jobStatus: Amazon.SES.ImportJobSummary.JobStatus?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("ProcessedRecordsCount")
        public var processedRecordsCount: Int32?
        @Named("FailedRecordsCount")
        public var failedRecordsCount: Int32?

        public init(
            jobId: String? = nil,
            importDestination: Amazon.SES.ImportDestination? = nil,
            jobStatus: Amazon.SES.ImportJobSummary.JobStatus? = nil,
            createdTimestamp: Double? = nil,
            processedRecordsCount: Int32? = nil,
            failedRecordsCount: Int32? = nil
        ) {
            self.jobId = jobId
            self.importDestination = importDestination
            self.jobStatus = jobStatus
            self.createdTimestamp = createdTimestamp
            self.processedRecordsCount = processedRecordsCount
            self.failedRecordsCount = failedRecordsCount
        }
    }
}

extension Amazon.SES.ImportJobSummary.JobStatus {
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

extension Amazon.SES.ImportJobSummary {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case processing
        case completed
        case failed
        case cancelled
        case other(String)
    }
}
