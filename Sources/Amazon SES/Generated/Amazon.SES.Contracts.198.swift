public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Ip: Sendable {
        package let contract: AmazonSESContracts.API
        package let ip: String
    }
}

extension Amazon.SES.Path.V2.Email {
    public func ip(_ ip: String) -> Amazon.SES.Path.V2.Email.Ip { .init(contract: contract, ip: ip) }
}

extension Amazon.SES.Path.V2.Email.Ip {
    public func getDedicatedIp() async throws(Amazon.SES.Failure) -> Amazon.SES.GetDedicatedIpResponse { try await self.contract.v2.email.dedicatedIps.getDedicatedIp(ip: self.ip) }
}
