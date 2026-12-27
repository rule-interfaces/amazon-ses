import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetExportJobResponse: Hashable, Sendable, JSON.Coded {
        @Named("JobId")
        public var jobId: String?
        @Named("ExportSourceType")
        public var exportSourceType: Amazon.SES.GetExportJobResponse.ExportSourceType?
        @Named("JobStatus")
        public var jobStatus: Amazon.SES.GetExportJobResponse.JobStatus?
        @Named("ExportDestination")
        public var exportDestination: Amazon.SES.ExportDestination?
        @Named("ExportDataSource")
        public var exportDataSource: Amazon.SES.ExportDataSource?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("CompletedTimestamp")
        public var completedTimestamp: Double?
        @Named("FailureInfo")
        public var failureInfo: Amazon.SES.FailureInfo?
        @Named("Statistics")
        public var statistics: Amazon.SES.ExportStatistics?

        public init(
            jobId: String? = nil,
            exportSourceType: Amazon.SES.GetExportJobResponse.ExportSourceType? = nil,
            jobStatus: Amazon.SES.GetExportJobResponse.JobStatus? = nil,
            exportDestination: Amazon.SES.ExportDestination? = nil,
            exportDataSource: Amazon.SES.ExportDataSource? = nil,
            createdTimestamp: Double? = nil,
            completedTimestamp: Double? = nil,
            failureInfo: Amazon.SES.FailureInfo? = nil,
            statistics: Amazon.SES.ExportStatistics? = nil
        ) {
            self.jobId = jobId
            self.exportSourceType = exportSourceType
            self.jobStatus = jobStatus
            self.exportDestination = exportDestination
            self.exportDataSource = exportDataSource
            self.createdTimestamp = createdTimestamp
            self.completedTimestamp = completedTimestamp
            self.failureInfo = failureInfo
            self.statistics = statistics
        }
    }
}

extension Amazon.SES.GetExportJobResponse.ExportSourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METRICS_DATA": .metricsData
            case "MESSAGE_INSIGHTS": .messageInsights
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricsData: "METRICS_DATA"
        case .messageInsights: "MESSAGE_INSIGHTS"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.GetExportJobResponse.JobStatus {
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

extension Amazon.SES.GetExportJobResponse {
    public enum ExportSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricsData
        case messageInsights
        case other(String)
    }
}

extension Amazon.SES.GetExportJobResponse {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case processing
        case completed
        case failed
        case cancelled
        case other(String)
    }
}
