public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct BlacklistReport: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public var blacklistReport: Amazon.SES.Path.V2.Email.DeliverabilityDashboard.BlacklistReport { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard.BlacklistReport {
    public func getBlacklistReports(blacklistItemNames: [String]) async throws(Amazon.SES.Failure) -> Amazon.SES.GetBlacklistReportsResponse {
        try await self.contract.v2.email.deliverabilityDashboard.blacklistReport.getBlacklistReports(
            AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.Request.GetBlacklistReportsQuery(blacklistItemNames: blacklistItemNames)
        )
    }
}
