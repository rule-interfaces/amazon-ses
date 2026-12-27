public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ExportJobs {
    public struct Item: Sendable {
        package let contract: AmazonSESContracts.API
        package let jobId: String
    }
}

extension Amazon.SES.Path.V2.Email.ExportJobs {
    public func callAsFunction(_ jobId: String) -> Amazon.SES.Path.V2.Email.ExportJobs.Item { .init(contract: contract, jobId: jobId) }
}

extension Amazon.SES.Path.V2.Email.ExportJobs.Item {
    public func getExportJob() async throws(Amazon.SES.Failure) -> Amazon.SES.GetExportJobResponse { try await self.contract.v2.email.exportJobs.getExportJob(jobId: self.jobId) }
}
