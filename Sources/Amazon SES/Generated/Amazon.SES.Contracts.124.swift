public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.ImportJobs {
    public struct List: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.ImportJobs {
    public var list: Amazon.SES.Path.V2.Email.ImportJobs.List { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.ImportJobs.List {
    public func listImportJobs(
        importDestinationType: AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs.ImportDestinationType? = nil,
        nextToken: String? = nil,
        pageSize: Int32? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListImportJobsResponse {
        try await self.contract.v2.email.importJobs.list.listImportJobs(
            AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs(importDestinationType: importDestinationType, nextToken: nextToken, pageSize: pageSize)
        )
    }
}
