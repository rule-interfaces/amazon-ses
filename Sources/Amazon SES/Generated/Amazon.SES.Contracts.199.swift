public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Ip {
    public struct Pool: Sendable {
        package let contract: AmazonSESContracts.API
        package let ip: String
    }
}

extension Amazon.SES.Path.V2.Email.Ip {
    public var pool: Amazon.SES.Path.V2.Email.Ip.Pool { .init(contract: contract, ip: ip) }
}

extension Amazon.SES.Path.V2.Email.Ip.Pool {
    public func putDedicatedIpInPool(destinationPoolName: String) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.dedicatedIps.pool.putDedicatedIpInPool(
            ip: self.ip,
            AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.Request.PutDedicatedIpInPool(destinationPoolName: destinationPoolName)
        )
    }
}
