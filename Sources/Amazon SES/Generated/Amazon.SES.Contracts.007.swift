public import Amazon_SES_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension AmazonSESContracts.API.V2.Email.ExportJobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func cancelExportJob(jobId: String) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ExportJobs.Cancel: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ExportJobs.Cancel.CancelExportJob: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/export-jobs"
        \.jobId
        "cancel"
    }
}
