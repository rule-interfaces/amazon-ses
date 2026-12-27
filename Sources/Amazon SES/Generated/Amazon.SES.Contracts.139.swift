public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Account.DedicatedIps {
    public struct Warmup: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Account.DedicatedIps {
    public var warmup: Amazon.SES.Path.V2.Email.Account.DedicatedIps.Warmup { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Account.DedicatedIps.Warmup {
    public func putAccountDedicatedIpWarmupAttributes(autoWarmupEnabled: Bool? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.account.dedicatedIps.warmup.putAccountDedicatedIpWarmupAttributes(
            AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.Request.PutAccountDedicatedIpWarmupAttributes(autoWarmupEnabled: autoWarmupEnabled)
        )
    }
}
