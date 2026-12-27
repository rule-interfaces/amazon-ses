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
    public struct DeliverabilityDashboard: DeliverabilityDashboard.Interface, Sendable {
        public protocol Interface {
            var test: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test { get }
            var blacklistReport: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport { get }
            var testReports: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports { get }
            var campaigns: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Campaigns { get }
            var statisticsReport: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport { get }
            var domains: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains { get }
            func getDeliverabilityDashboardOptions() async throws(Amazon.SES.Failure) -> Amazon.SES.GetDeliverabilityDashboardOptionsResponse
            func putDeliverabilityDashboardOption(_ request: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Request.PutDeliverabilityDashboardOption) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.GetDeliverabilityDashboardOptions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/deliverability-dashboard"
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.PutDeliverabilityDashboardOption: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/deliverability-dashboard"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Request.PutDeliverabilityDashboardOption.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDeliverabilityDashboardOption: Hashable, Sendable, JSON.Coded {
        @Named("DashboardEnabled")
        public var dashboardEnabled: Bool
        @Named("SubscribedDomains")
        public var subscribedDomains: [Amazon.SES.DomainDeliverabilityTrackingOption]?

        public init(dashboardEnabled: Bool, subscribedDomains: [Amazon.SES.DomainDeliverabilityTrackingOption]? = nil) {
            self.dashboardEnabled = dashboardEnabled
            self.subscribedDomains = subscribedDomains
        }
    }
}
