public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Suppression {
    public struct EmailAddress: Sendable {
        package let contract: AmazonSESContracts.API
        package let emailAddress: String
    }
}

extension Amazon.SES.Path.V2.Email.Suppression {
    public func emailAddress(_ emailAddress: String) -> Amazon.SES.Path.V2.Email.Suppression.EmailAddress { .init(contract: contract, emailAddress: emailAddress) }
}

extension Amazon.SES.Path.V2.Email.Suppression.EmailAddress {
    public func getSuppressedDestination(tenantName: String? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.GetSuppressedDestinationResponse {
        try await self.contract.v2.email.suppression.addresses.getSuppressedDestination(
            emailAddress: self.emailAddress,
            AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.GetSuppressedDestinationQuery(tenantName: tenantName)
        )
    }

    public func deleteSuppressedDestination(tenantName: String? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.suppression.addresses.deleteSuppressedDestination(
            emailAddress: self.emailAddress,
            AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.DeleteSuppressedDestinationQuery(tenantName: tenantName)
        )
    }
}
