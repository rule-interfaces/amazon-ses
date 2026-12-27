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
    public struct ExportJobs: ExportJobs.Interface, Sendable {
        public protocol Interface {
            var cancel: AmazonSESContracts.API.V2.Email.ExportJobs.Cancel { get }
            func createExportJob(_ request: AmazonSESContracts.API.V2.Email.ExportJobs.Request.CreateExportJob) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateExportJobResponse
            func getExportJob(jobId: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetExportJobResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ExportJobs: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ExportJobs.CreateExportJob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/export-jobs"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ExportJobs.Request.CreateExportJob.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ExportJobs.GetExportJob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/export-jobs"
        \.jobId
    }
}

extension AmazonSESContracts.API.V2.Email.ExportJobs {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ExportJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateExportJob: Hashable, Sendable, JSON.Coded {
        @Named("ExportDataSource")
        public var exportDataSource: Amazon.SES.ExportDataSource
        @Named("ExportDestination")
        public var exportDestination: Amazon.SES.ExportDestination

        public init(exportDataSource: Amazon.SES.ExportDataSource, exportDestination: Amazon.SES.ExportDestination) {
            self.exportDataSource = exportDataSource
            self.exportDestination = exportDestination
        }
    }
}
