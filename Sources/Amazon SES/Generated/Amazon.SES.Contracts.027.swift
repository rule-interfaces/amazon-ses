public import Amazon_SES_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Campaigns: Campaigns.Interface, Sendable {
        public protocol Interface {
            func getDomainDeliverabilityCampaign(campaignId: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetDomainDeliverabilityCampaignResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Campaigns: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Campaigns.GetDomainDeliverabilityCampaign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/deliverability-dashboard/campaigns"
        \.campaignId
    }
}
