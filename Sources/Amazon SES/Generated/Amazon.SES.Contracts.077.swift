public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListExportJobs: ListExportJobs.Interface, Sendable {
        public protocol Interface {
            func listExportJobs(_ request: AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs) async throws(Amazon.SES.Failure) -> Amazon.SES.ListExportJobsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ListExportJobs: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ListExportJobs.ListExportJobs: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/list-export-jobs"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ListExportJobs {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ListExportJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExportJobs: Hashable, Sendable, JSON.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?
        @Named("ExportSourceType")
        public var exportSourceType: AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.ExportSourceType?
        @Named("JobStatus")
        public var jobStatus: AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.JobStatus?

        public init(
            nextToken: String? = nil,
            pageSize: Int32? = nil,
            exportSourceType: AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.ExportSourceType? = nil,
            jobStatus: AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.JobStatus? = nil
        ) {
            self.nextToken = nextToken
            self.pageSize = pageSize
            self.exportSourceType = exportSourceType
            self.jobStatus = jobStatus
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.ExportSourceType {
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

extension AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.JobStatus {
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

extension AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs {
    public enum ExportSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricsData
        case messageInsights
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs {
    public enum JobStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case processing
        case completed
        case failed
        case cancelled
        case other(String)
    }
}
