public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Metrics {
    public struct Batch: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Metrics {
    public var batch: Amazon.SES.Path.V2.Email.Metrics.Batch { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Metrics.Batch {
    public func batchGetMetricData(queries: [Amazon.SES.BatchGetMetricDataQuery]) async throws(Amazon.SES.Failure) -> Amazon.SES.BatchGetMetricDataResponse {
        try await self.contract.v2.email.metrics.batch.batchGetMetricData(AmazonSESContracts.API.V2.Email.Metrics.Batch.Request.BatchGetMetricData(queries: queries))
    }
}
