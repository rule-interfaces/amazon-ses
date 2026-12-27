import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainDeliverabilityTrackingOption: Hashable, Sendable, JSON.Coded {
        @Named("Domain")
        public var domain: String?
        @Named("SubscriptionStartDate")
        public var subscriptionStartDate: Double?
        @Named("InboxPlacementTrackingOption")
        public var inboxPlacementTrackingOption: Amazon.SES.InboxPlacementTrackingOption?

        public init(domain: String? = nil, subscriptionStartDate: Double? = nil, inboxPlacementTrackingOption: Amazon.SES.InboxPlacementTrackingOption? = nil) {
            self.domain = domain
            self.subscriptionStartDate = subscriptionStartDate
            self.inboxPlacementTrackingOption = inboxPlacementTrackingOption
        }
    }
}
