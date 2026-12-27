public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct ListExportJobs: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var listExportJobs: Amazon.SES.Path.V2.Email.ListExportJobs { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.ListExportJobs {
    public func listExportJobs(
        nextToken: String? = nil,
        pageSize: Int32? = nil,
        exportSourceType: AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.ExportSourceType? = nil,
        jobStatus: AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.JobStatus? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListExportJobsResponse {
        try await self.contract.v2.email.listExportJobs.listExportJobs(
            AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs(nextToken: nextToken, pageSize: pageSize, exportSourceType: exportSourceType, jobStatus: jobStatus)
        )
    }
}
