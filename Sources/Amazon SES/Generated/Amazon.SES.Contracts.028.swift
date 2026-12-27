public import Amazon_SES_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct StatisticsReport: StatisticsReport.Interface, Sendable {
        public protocol Interface {
            func getDomainStatisticsReport(
                domain: String,
                _ query: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.Request.GetDomainStatisticsReportQuery
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.GetDomainStatisticsReportResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.GetDomainStatisticsReport: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/deliverability-dashboard/statistics-report"
        \.domain
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.Request.GetDomainStatisticsReportQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDomainStatisticsReportQuery: Hashable, Sendable, Form.Coded {
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}
