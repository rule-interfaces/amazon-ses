public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct Campaigns: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public var campaigns: Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Campaigns { .init(contract: contract) }
}
