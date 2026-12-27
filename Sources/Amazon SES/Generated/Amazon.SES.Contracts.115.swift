public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct Report: Sendable {
        package let contract: AmazonSESContracts.API
        package let reportId: String
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public func report(_ reportId: String) -> Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Report { .init(contract: contract, reportId: reportId) }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Report {
    public func getDeliverabilityTestReport() async throws(Amazon.SES.Failure) -> Amazon.SES.GetDeliverabilityTestReportResponse {
        try await self.contract.v2.email.deliverabilityDashboard.testReports.getDeliverabilityTestReport(reportId: self.reportId)
    }
}
