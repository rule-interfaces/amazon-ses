public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct DedicatedIps: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var dedicatedIps: Amazon.SES.Path.V2.Email.DedicatedIps { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.DedicatedIps {
    public func getDedicatedIps(poolName: String? = nil, nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.GetDedicatedIpsResponse {
        try await self.contract.v2.email.dedicatedIps.getDedicatedIps(
            AmazonSESContracts.API.V2.Email.DedicatedIps.Request.GetDedicatedIpsQuery(poolName: poolName, nextToken: nextToken, pageSize: pageSize)
        )
    }
}
