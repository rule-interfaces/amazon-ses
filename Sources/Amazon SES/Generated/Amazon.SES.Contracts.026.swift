public import Amazon_SES_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestReports: TestReports.Interface, Sendable {
        public protocol Interface {
            func getDeliverabilityTestReport(reportId: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetDeliverabilityTestReportResponse
            func listDeliverabilityTestReports(
                _ query: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.Request.ListDeliverabilityTestReportsQuery
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListDeliverabilityTestReportsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.GetDeliverabilityTestReport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/deliverability-dashboard/test-reports"
        \.reportId
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.ListDeliverabilityTestReports: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/deliverability-dashboard/test-reports"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.Request.ListDeliverabilityTestReportsQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListDeliverabilityTestReportsQuery: Hashable, Sendable, Form.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(nextToken: String? = nil, pageSize: Int32? = nil) {
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}
