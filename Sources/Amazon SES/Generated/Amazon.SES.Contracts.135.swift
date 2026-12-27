public import Amazon_SES_Types
public import Coder
public import IETF_RFC_3339

extension Amazon.SES.Path.V2.Email.Suppression {
    public struct Addresses: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Suppression {
    public var addresses: Amazon.SES.Path.V2.Email.Suppression.Addresses { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Suppression.Addresses {
    public func listSuppressedDestinations(
        tenantName: String? = nil,
        reason: [AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery.Reason]? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        nextToken: String? = nil,
        pageSize: Int32? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListSuppressedDestinationsResponse {
        try await self.contract.v2.email.suppression.addresses.listSuppressedDestinations(
            AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery(
                tenantName: tenantName,
                reason: reason,
                startDate: startDate,
                endDate: endDate,
                nextToken: nextToken,
                pageSize: pageSize
            )
        )
    }

    public func putSuppressedDestination(
        emailAddress: String,
        reason: AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination.Reason,
        tenantName: String? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.suppression.addresses.putSuppressedDestination(
            AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination(emailAddress: emailAddress, reason: reason, tenantName: tenantName)
        )
    }
}
