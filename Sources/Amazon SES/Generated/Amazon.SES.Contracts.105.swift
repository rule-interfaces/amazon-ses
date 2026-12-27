public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct CustomVerificationEmailTemplates: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var customVerificationEmailTemplates: Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates {
    public func listCustomVerificationEmailTemplates(nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListCustomVerificationEmailTemplatesResponse {
        try await self.contract.v2.email.customVerificationEmailTemplates.listCustomVerificationEmailTemplates(
            AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.ListCustomVerificationEmailTemplatesQuery(nextToken: nextToken, pageSize: pageSize)
        )
    }

    public func createCustomVerificationEmailTemplate(
        templateName: String,
        fromEmailAddress: String,
        templateSubject: String,
        templateContent: String,
        successRedirectionUrl: String,
        failureRedirectionUrl: String,
        tags: [Amazon.SES.Tag]? = nil
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.customVerificationEmailTemplates.createCustomVerificationEmailTemplate(
            AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.CreateCustomVerificationEmailTemplate(
                templateName: templateName,
                fromEmailAddress: fromEmailAddress,
                templateSubject: templateSubject,
                templateContent: templateContent,
                successRedirectionUrl: successRedirectionUrl,
                failureRedirectionUrl: failureRedirectionUrl,
                tags: tags
            )
        )
    }
}
