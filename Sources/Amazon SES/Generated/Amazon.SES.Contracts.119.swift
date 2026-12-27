public import Amazon_SES_Types
public import Coder
public import IETF_RFC_3339

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard.SubscribedDomain {
    public struct Campaigns: Sendable {
        package let contract: AmazonSESContracts.API
        package let subscribedDomain: String
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard.SubscribedDomain {
    public var campaigns: Amazon.SES.Path.V2.Email.DeliverabilityDashboard.SubscribedDomain.Campaigns { .init(contract: contract, subscribedDomain: subscribedDomain) }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard.SubscribedDomain.Campaigns {
    public func listDomainDeliverabilityCampaigns(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        nextToken: String? = nil,
        pageSize: Int32? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListDomainDeliverabilityCampaignsResponse {
        try await self.contract.v2.email.deliverabilityDashboard.domains.campaigns.listDomainDeliverabilityCampaigns(
            subscribedDomain: self.subscribedDomain,
            AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.Request.ListDomainDeliverabilityCampaignsQuery(
                startDate: startDate,
                endDate: endDate,
                nextToken: nextToken,
                pageSize: pageSize
            )
        )
    }
}
