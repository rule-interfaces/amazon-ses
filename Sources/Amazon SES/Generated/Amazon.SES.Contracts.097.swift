public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Identity.Certificates {
    public struct List: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Identity.Certificates {
    public var list: Amazon.SES.Path.V2.Email.Identity.Certificates.List { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Identity.Certificates.List {
    public func listEmailIdentityCertificates(
        emailIdentity: String,
        nextToken: String? = nil,
        pageSize: Int32? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListEmailIdentityCertificatesResponse {
        try await self.contract.v2.email.identity.certificates.list.listEmailIdentityCertificates(
            AmazonSESContracts.API.V2.Email.Identity.Certificates.List.Request.ListEmailIdentityCertificates(emailIdentity: emailIdentity, nextToken: nextToken, pageSize: pageSize)
        )
    }
}
