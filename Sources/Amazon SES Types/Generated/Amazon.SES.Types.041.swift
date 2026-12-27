import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliverabilityDashboardOptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("DashboardEnabled")
        public var dashboardEnabled: Bool
        @Named("SubscriptionExpiryDate")
        public var subscriptionExpiryDate: Double?
        @Named("AccountStatus")
        public var accountStatus: Amazon.SES.GetDeliverabilityDashboardOptionsResponse.AccountStatus?
        @Named("ActiveSubscribedDomains")
        public var activeSubscribedDomains: [Amazon.SES.DomainDeliverabilityTrackingOption]?
        @Named("PendingExpirationSubscribedDomains")
        public var pendingExpirationSubscribedDomains: [Amazon.SES.DomainDeliverabilityTrackingOption]?

        public init(
            dashboardEnabled: Bool,
            subscriptionExpiryDate: Double? = nil,
            accountStatus: Amazon.SES.GetDeliverabilityDashboardOptionsResponse.AccountStatus? = nil,
            activeSubscribedDomains: [Amazon.SES.DomainDeliverabilityTrackingOption]? = nil,
            pendingExpirationSubscribedDomains: [Amazon.SES.DomainDeliverabilityTrackingOption]? = nil
        ) {
            self.dashboardEnabled = dashboardEnabled
            self.subscriptionExpiryDate = subscriptionExpiryDate
            self.accountStatus = accountStatus
            self.activeSubscribedDomains = activeSubscribedDomains
            self.pendingExpirationSubscribedDomains = pendingExpirationSubscribedDomains
        }
    }
}

extension Amazon.SES.GetDeliverabilityDashboardOptionsResponse.AccountStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "PENDING_EXPIRATION": .pendingExpiration
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .pendingExpiration: "PENDING_EXPIRATION"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.GetDeliverabilityDashboardOptionsResponse {
    public enum AccountStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pendingExpiration
        case disabled
        case other(String)
    }
}
