public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Endpoint: Sendable {
        package let contract: AmazonSESContracts.API
        package let endpointName: String
    }
}

extension Amazon.SES.Path.V2.Email {
    public func endpoint(_ endpointName: String) -> Amazon.SES.Path.V2.Email.Endpoint { .init(contract: contract, endpointName: endpointName) }
}

extension Amazon.SES.Path.V2.Email.Endpoint {
    public func getMultiRegionEndpoint() async throws(Amazon.SES.Failure) -> Amazon.SES.GetMultiRegionEndpointResponse {
        try await self.contract.v2.email.multiRegionEndpoints.getMultiRegionEndpoint(endpointName: self.endpointName)
    }

    public func deleteMultiRegionEndpoint() async throws(Amazon.SES.Failure) -> Amazon.SES.DeleteMultiRegionEndpointResponse {
        try await self.contract.v2.email.multiRegionEndpoints.deleteMultiRegionEndpoint(endpointName: self.endpointName)
    }
}
