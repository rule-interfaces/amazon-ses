public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Ip {
    public struct Warmup: Sendable {
        package let contract: AmazonSESContracts.API
        package let ip: String
    }
}

extension Amazon.SES.Path.V2.Email.Ip {
    public var warmup: Amazon.SES.Path.V2.Email.Ip.Warmup { .init(contract: contract, ip: ip) }
}

extension Amazon.SES.Path.V2.Email.Ip.Warmup {
    public func putDedicatedIpWarmupAttributes(warmupPercentage: Int32) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.dedicatedIps.warmup.putDedicatedIpWarmupAttributes(
            ip: self.ip,
            AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.Request.PutDedicatedIpWarmupAttributes(warmupPercentage: warmupPercentage)
        )
    }
}
