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

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            func listDomainDeliverabilityCampaigns(
                subscribedDomain: String,
                _ query: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.Request.ListDomainDeliverabilityCampaignsQuery
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListDomainDeliverabilityCampaignsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.ListDomainDeliverabilityCampaigns: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/deliverability-dashboard/domains"
        \.subscribedDomain
        "campaigns"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.Request.ListDomainDeliverabilityCampaignsQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListDomainDeliverabilityCampaignsQuery: Hashable, Sendable, Form.Coded {
        @Named("StartDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("EndDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, nextToken: String? = nil, pageSize: Int32? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}
