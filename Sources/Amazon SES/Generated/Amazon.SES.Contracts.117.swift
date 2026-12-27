public import Amazon_SES_Types
public import Coder
public import IETF_RFC_3339

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public struct Domain: Sendable {
        package let contract: AmazonSESContracts.API
        package let domain: String
    }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard {
    public func domain(_ domain: String) -> Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Domain { .init(contract: contract, domain: domain) }
}

extension Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Domain {
    public func getDomainStatisticsReport(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.GetDomainStatisticsReportResponse {
        try await self.contract.v2.email.deliverabilityDashboard.statisticsReport.getDomainStatisticsReport(
            domain: self.domain,
            AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.Request.GetDomainStatisticsReportQuery(startDate: startDate, endDate: endDate)
        )
    }
}
