public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ImportJobs {
    public struct Item: Sendable {
        package let contract: AmazonSESContracts.API
        package let jobId: String
    }
}

extension Amazon.SES.Path.V2.Email.ImportJobs {
    public func callAsFunction(_ jobId: String) -> Amazon.SES.Path.V2.Email.ImportJobs.Item { .init(contract: contract, jobId: jobId) }
}

extension Amazon.SES.Path.V2.Email.ImportJobs.Item {
    public func getImportJob() async throws(Amazon.SES.Failure) -> Amazon.SES.GetImportJobResponse { try await self.contract.v2.email.importJobs.getImportJob(jobId: self.jobId) }
}
