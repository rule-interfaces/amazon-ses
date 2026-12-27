import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDomainDeliverabilityCampaignResponse: Hashable, Sendable, JSON.Coded {
        @Named("DomainDeliverabilityCampaign")
        public var domainDeliverabilityCampaign: Amazon.SES.DomainDeliverabilityCampaign

        public init(domainDeliverabilityCampaign: Amazon.SES.DomainDeliverabilityCampaign) {
            self.domainDeliverabilityCampaign = domainDeliverabilityCampaign
        }
    }
}
