public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct ExportJobs: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var exportJobs: Amazon.SES.Path.V2.Email.ExportJobs { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.ExportJobs {
    public func createExportJob(exportDataSource: Amazon.SES.ExportDataSource, exportDestination: Amazon.SES.ExportDestination) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateExportJobResponse {
        try await self.contract.v2.email.exportJobs.createExportJob(
            AmazonSESContracts.API.V2.Email.ExportJobs.Request.CreateExportJob(exportDataSource: exportDataSource, exportDestination: exportDestination)
        )
    }
}
