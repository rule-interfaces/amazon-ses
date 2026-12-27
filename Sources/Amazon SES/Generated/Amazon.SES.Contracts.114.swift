public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct Domains: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public var domains: Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Domains { .init(contract: contract) }
}
