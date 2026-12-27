public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ExportJobs.Item {
    public struct Cancel: Sendable {
        package let contract: AmazonSESContracts.API
        package let jobId: String
    }
}

extension Amazon.SES.Path.V2.Email.ExportJobs.Item {
    public var cancel: Amazon.SES.Path.V2.Email.ExportJobs.Item.Cancel { .init(contract: contract, jobId: jobId) }
}

extension Amazon.SES.Path.V2.Email.ExportJobs.Item.Cancel {
    public func cancelExportJob() async throws(Amazon.SES.Failure) { try await self.contract.v2.email.exportJobs.cancel.cancelExportJob(jobId: self.jobId) }
}
