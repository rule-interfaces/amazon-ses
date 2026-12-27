public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Vdm {
    public struct Health: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Vdm {
    public var health: Amazon.SES.Path.V2.Email.Vdm.Health { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Vdm.Health {
    public func getHealth() async throws(Amazon.SES.Failure) -> Amazon.SES.GetHealthResponse { try await self.contract.v2.email.vdm.health.getHealth() }
}
