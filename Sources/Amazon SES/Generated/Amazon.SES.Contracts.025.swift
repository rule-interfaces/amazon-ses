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
    public struct BlacklistReport: BlacklistReport.Interface, Sendable {
        public protocol Interface {
            func getBlacklistReports(
                _ query: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.Request.GetBlacklistReportsQuery
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.GetBlacklistReportsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.GetBlacklistReports: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/deliverability-dashboard/blacklist-report"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.Request.GetBlacklistReportsQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetBlacklistReportsQuery: Hashable, Sendable, Form.Coded {
        @Named("BlacklistItemNames")
        public var blacklistItemNames: [String]

        public init(blacklistItemNames: [String]) {
            self.blacklistItemNames = blacklistItemNames
        }
    }
}
