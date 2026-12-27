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
    public struct ImportJobs: ImportJobs.Interface, Sendable {
        public protocol Interface {
            var list: AmazonSESContracts.API.V2.Email.ImportJobs.List { get }
            func createImportJob(_ request: AmazonSESContracts.API.V2.Email.ImportJobs.Request.CreateImportJob) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateImportJobResponse
            func getImportJob(jobId: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetImportJobResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ImportJobs: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ImportJobs.CreateImportJob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/import-jobs"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ImportJobs.Request.CreateImportJob.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ImportJobs.GetImportJob: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/import-jobs"
        \.jobId
    }
}

extension AmazonSESContracts.API.V2.Email.ImportJobs {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ImportJobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateImportJob: Hashable, Sendable, JSON.Coded {
        @Named("ImportDestination")
        public var importDestination: Amazon.SES.ImportDestination
        @Named("ImportDataSource")
        public var importDataSource: Amazon.SES.ImportDataSource

        public init(importDestination: Amazon.SES.ImportDestination, importDataSource: Amazon.SES.ImportDataSource) {
            self.importDestination = importDestination
            self.importDataSource = importDataSource
        }
    }
}
