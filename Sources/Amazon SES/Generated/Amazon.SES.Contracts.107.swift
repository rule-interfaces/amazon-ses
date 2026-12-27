public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct DedicatedIpPools: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var dedicatedIpPools: Amazon.SES.Path.V2.Email.DedicatedIpPools { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.DedicatedIpPools {
    public func listDedicatedIpPools(nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListDedicatedIpPoolsResponse {
        try await self.contract.v2.email.dedicatedIpPools.listDedicatedIpPools(
            AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.ListDedicatedIpPoolsQuery(nextToken: nextToken, pageSize: pageSize)
        )
    }

    public func createDedicatedIpPool(
        poolName: String,
        tags: [Amazon.SES.Tag]? = nil,
        scalingMode: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool.ScalingMode? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.dedicatedIpPools.createDedicatedIpPool(
            AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool(poolName: poolName, tags: tags, scalingMode: scalingMode)
        )
    }
}
