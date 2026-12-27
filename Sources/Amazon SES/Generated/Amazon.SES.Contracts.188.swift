public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Pool {
    public struct Scaling: Sendable {
        package let contract: AmazonSESContracts.API
        package let poolName: String
    }
}

extension Amazon.SES.Path.V2.Email.Pool {
    public var scaling: Amazon.SES.Path.V2.Email.Pool.Scaling { .init(contract: contract, poolName: poolName) }
}

extension Amazon.SES.Path.V2.Email.Pool.Scaling {
    public func putDedicatedIpPoolScalingAttributes(
        scalingMode: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes.ScalingMode
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.dedicatedIpPools.scaling.putDedicatedIpPoolScalingAttributes(
            poolName: self.poolName,
            AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes(scalingMode: scalingMode)
        )
    }
}
