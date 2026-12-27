public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct Test: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public var test: Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Test { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Test {
    public func createDeliverabilityTestReport(
        fromEmailAddress: String,
        content: Amazon.SES.EmailContent,
        reportName: String? = nil,
        tags: [Amazon.SES.Tag]? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateDeliverabilityTestReportResponse {
        try await self.contract.v2.email.deliverabilityDashboard.test.createDeliverabilityTestReport(
            AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.Request.CreateDeliverabilityTestReport(
                fromEmailAddress: fromEmailAddress,
                content: content,
                reportName: reportName,
                tags: tags
            )
        )
    }
}
