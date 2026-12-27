public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct Campaign: Sendable {
        package let contract: AmazonSESContracts.API
        package let campaignId: String
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public func campaign(_ campaignId: String) -> Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Campaign { .init(contract: contract, campaignId: campaignId) }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Campaign {
    public func getDomainDeliverabilityCampaign() async throws(Amazon.SES.Failure) -> Amazon.SES.GetDomainDeliverabilityCampaignResponse {
        try await self.contract.v2.email.deliverabilityDashboard.campaigns.getDomainDeliverabilityCampaign(campaignId: self.campaignId)
    }
}
