public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct TestReports: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public var testReports: Amazon.SES.Path.V2.Email.DeliverabilityDashboard.TestReports { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard.TestReports {
    public func listDeliverabilityTestReports(nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListDeliverabilityTestReportsResponse {
        try await self.contract.v2.email.deliverabilityDashboard.testReports.listDeliverabilityTestReports(
            AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.Request.ListDeliverabilityTestReportsQuery(nextToken: nextToken, pageSize: pageSize)
        )
    }
}
