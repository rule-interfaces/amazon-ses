import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportJobSummary: Hashable, Sendable, JSON.Coded {
        @Named("JobId")
        public var jobId: String?
        @Named("ExportSourceType")
        public var exportSourceType: Amazon.SES.ExportJobSummary.ExportSourceType?
        @Named("JobStatus")
        public var jobStatus: Amazon.SES.ExportJobSummary.JobStatus?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("CompletedTimestamp")
        public var completedTimestamp: Double?

        public init(
            jobId: String? = nil,
            exportSourceType: Amazon.SES.ExportJobSummary.ExportSourceType? = nil,
            jobStatus: Amazon.SES.ExportJobSummary.JobStatus? = nil,
            createdTimestamp: Double? = nil,
            completedTimestamp: Double? = nil
        ) {
            self.jobId = jobId
            self.exportSourceType = exportSourceType
            self.jobStatus = jobStatus
            self.createdTimestamp = createdTimestamp
            self.completedTimestamp = completedTimestamp
        }
    }
}

extension Amazon.SES.ExportJobSummary.ExportSourceType {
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

extension Amazon.SES.ExportJobSummary.JobStatus {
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

extension Amazon.SES.ExportJobSummary {
    public enum ExportSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricsData
        case messageInsights
        case other(String)
    }
}

extension Amazon.SES.ExportJobSummary {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case processing
        case completed
        case failed
        case cancelled
        case other(String)
    }
}
