import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDomainDeliverabilityCampaignsResponse: Hashable, Sendable, JSON.Coded {
        @Named("DomainDeliverabilityCampaigns")
        public var domainDeliverabilityCampaigns: [Amazon.SES.DomainDeliverabilityCampaign]
        @Named("NextToken")
        public var nextToken: String?

        public init(domainDeliverabilityCampaigns: [Amazon.SES.DomainDeliverabilityCampaign], nextToken: String? = nil) {
            self.domainDeliverabilityCampaigns = domainDeliverabilityCampaigns
            self.nextToken = nextToken
        }
    }
}
