public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct ImportJobs: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var importJobs: Amazon.SES.Path.V2.Email.ImportJobs { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.ImportJobs {
    public func createImportJob(importDestination: Amazon.SES.ImportDestination, importDataSource: Amazon.SES.ImportDataSource) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateImportJobResponse {
        try await self.contract.v2.email.importJobs.createImportJob(
            AmazonSESContracts.API.V2.Email.ImportJobs.Request.CreateImportJob(importDestination: importDestination, importDataSource: importDataSource)
        )
    }
}
