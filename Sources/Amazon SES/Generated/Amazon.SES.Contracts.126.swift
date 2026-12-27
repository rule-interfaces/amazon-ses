public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct MultiRegionEndpoints: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var multiRegionEndpoints: Amazon.SES.Path.V2.Email.MultiRegionEndpoints { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.MultiRegionEndpoints {
    public func listMultiRegionEndpoints(nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListMultiRegionEndpointsResponse {
        try await self.contract.v2.email.multiRegionEndpoints.listMultiRegionEndpoints(
            AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request.ListMultiRegionEndpointsQuery(nextToken: nextToken, pageSize: pageSize)
        )
    }

    public func createMultiRegionEndpoint(
        endpointName: String,
        details: Amazon.SES.Details,
        tags: [Amazon.SES.Tag]? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.CreateMultiRegionEndpointResponse {
        try await self.contract.v2.email.multiRegionEndpoints.createMultiRegionEndpoint(
            AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request.CreateMultiRegionEndpoint(endpointName: endpointName, details: details, tags: tags)
        )
    }
}
