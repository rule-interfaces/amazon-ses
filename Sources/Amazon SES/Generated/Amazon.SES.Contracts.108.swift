public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct DeliverabilityDashboard: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var deliverabilityDashboard: Amazon.SES.Path.V2.Email.DeliverabilityDashboard { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public func getDeliverabilityDashboardOptions() async throws(Amazon.SES.Failure) -> Amazon.SES.GetDeliverabilityDashboardOptionsResponse {
        try await self.contract.v2.email.deliverabilityDashboard.getDeliverabilityDashboardOptions()
    }

    public func putDeliverabilityDashboardOption(dashboardEnabled: Bool, subscribedDomains: [Amazon.SES.DomainDeliverabilityTrackingOption]? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.deliverabilityDashboard.putDeliverabilityDashboardOption(
            AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Request.PutDeliverabilityDashboardOption(dashboardEnabled: dashboardEnabled, subscribedDomains: subscribedDomains)
        )
    }
}
