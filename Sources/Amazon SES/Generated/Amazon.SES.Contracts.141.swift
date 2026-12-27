public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Account {
    public struct Details: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Account {
    public var details: Amazon.SES.Path.V2.Email.Account.Details { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Account.Details {
    public func putAccountDetails(
        mailType: AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.MailType,
        websiteUrl: String,
        contactLanguage: AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.ContactLanguage? = nil,
        useCaseDescription: String? = nil,
        additionalContactEmailAddresses: [String]? = nil,
        productionAccessEnabled: Bool? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.account.details.putAccountDetails(
            AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails(
                mailType: mailType,
                websiteUrl: websiteUrl,
                contactLanguage: contactLanguage,
                useCaseDescription: useCaseDescription,
                additionalContactEmailAddresses: additionalContactEmailAddresses,
                productionAccessEnabled: productionAccessEnabled
            )
        )
    }
}
