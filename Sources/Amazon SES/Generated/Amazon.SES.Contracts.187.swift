public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Pool: Sendable {
        package let contract: AmazonSESContracts.API
        package let poolName: String
    }
}

extension Amazon.SES.Path.V2.Email {
    public func pool(_ poolName: String) -> Amazon.SES.Path.V2.Email.Pool { .init(contract: contract, poolName: poolName) }
}

extension Amazon.SES.Path.V2.Email.Pool {
    public func getDedicatedIpPool() async throws(Amazon.SES.Failure) -> Amazon.SES.GetDedicatedIpPoolResponse {
        try await self.contract.v2.email.dedicatedIpPools.getDedicatedIpPool(poolName: self.poolName)
    }

    public func deleteDedicatedIpPool() async throws(Amazon.SES.Failure) { try await self.contract.v2.email.dedicatedIpPools.deleteDedicatedIpPool(poolName: self.poolName) }
}
