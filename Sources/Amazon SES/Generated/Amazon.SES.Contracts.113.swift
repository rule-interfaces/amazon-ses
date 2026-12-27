public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct StatisticsReport: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public var statisticsReport: Amazon.SES.Path.V2.Email.DeliverabilityDashboard.StatisticsReport { .init(contract: contract) }
}
