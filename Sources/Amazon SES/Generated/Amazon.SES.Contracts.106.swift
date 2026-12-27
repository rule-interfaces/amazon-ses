public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates {
    public struct Item: Sendable {
        package let contract: AmazonSESContracts.API
        package let templateName: String
    }
}

extension Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates {
    public func callAsFunction(_ templateName: String) -> Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates.Item { .init(contract: contract, templateName: templateName) }
}

extension Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates.Item {
    public func getCustomVerificationEmailTemplate() async throws(Amazon.SES.Failure) -> Amazon.SES.GetCustomVerificationEmailTemplateResponse {
        try await self.contract.v2.email.customVerificationEmailTemplates.getCustomVerificationEmailTemplate(templateName: self.templateName)
    }

    public func updateCustomVerificationEmailTemplate(
        fromEmailAddress: String,
        templateSubject: String,
        templateContent: String,
        successRedirectionUrl: String,
        failureRedirectionUrl: String
    ) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.customVerificationEmailTemplates.updateCustomVerificationEmailTemplate(
            templateName: self.templateName,
            AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.UpdateCustomVerificationEmailTemplate(
                fromEmailAddress: fromEmailAddress,
                templateSubject: templateSubject,
                templateContent: templateContent,
                successRedirectionUrl: successRedirectionUrl,
                failureRedirectionUrl: failureRedirectionUrl
            )
        )
    }

    public func deleteCustomVerificationEmailTemplate() async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.customVerificationEmailTemplates.deleteCustomVerificationEmailTemplate(templateName: self.templateName)
    }
}
