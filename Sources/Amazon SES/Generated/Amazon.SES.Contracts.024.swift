public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func createDeliverabilityTestReport(
                _ request: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.Request.CreateDeliverabilityTestReport
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateDeliverabilityTestReportResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.CreateDeliverabilityTestReport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/deliverability-dashboard/test"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.Request.CreateDeliverabilityTestReport.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeliverabilityTestReport: Hashable, Sendable, JSON.Coded {
        @Named("FromEmailAddress")
        public var fromEmailAddress: String
        @Named("Content")
        public var content: Amazon.SES.EmailContent
        @Named("ReportName")
        public var reportName: String?
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?

        public init(fromEmailAddress: String, content: Amazon.SES.EmailContent, reportName: String? = nil, tags: [Amazon.SES.Tag]? = nil) {
            self.fromEmailAddress = fromEmailAddress
            self.content = content
            self.reportName = reportName
            self.tags = tags
        }
    }
}
