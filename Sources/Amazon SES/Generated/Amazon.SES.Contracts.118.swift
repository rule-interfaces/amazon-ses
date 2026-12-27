public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct SubscribedDomain: Sendable {
        package let contract: AmazonSESContracts.API
        package let subscribedDomain: String
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public func subscribedDomain(_ subscribedDomain: String) -> Amazon.SES.Path.V2.Email.DeliverabilityDashboard.SubscribedDomain { .init(contract: contract, subscribedDomain: subscribedDomain) }
}
