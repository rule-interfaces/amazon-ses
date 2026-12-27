public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Templates {
    public struct Item: Sendable {
        package let contract: AmazonSESContracts.API
        package let templateName: String
    }
}

extension Amazon.SES.Path.V2.Email.Templates {
    public func callAsFunction(_ templateName: String) -> Amazon.SES.Path.V2.Email.Templates.Item { .init(contract: contract, templateName: templateName) }
}

extension Amazon.SES.Path.V2.Email.Templates.Item {
    public func getEmailTemplate() async throws(Amazon.SES.Failure) -> Amazon.SES.GetEmailTemplateResponse {
        try await self.contract.v2.email.templates.getEmailTemplate(templateName: self.templateName)
    }

    public func updateEmailTemplate(templateContent: Amazon.SES.EmailTemplateContent) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.templates.updateEmailTemplate(
            templateName: self.templateName,
            AmazonSESContracts.API.V2.Email.Templates.Request.UpdateEmailTemplate(templateContent: templateContent)
        )
    }

    public func deleteEmailTemplate() async throws(Amazon.SES.Failure) { try await self.contract.v2.email.templates.deleteEmailTemplate(templateName: self.templateName) }

    public func testRenderEmailTemplate(templateData: String) async throws(Amazon.SES.Failure) -> Amazon.SES.TestRenderEmailTemplateResponse {
        try await self.contract.v2.email.templates.testRenderEmailTemplate(
            templateName: self.templateName,
            AmazonSESContracts.API.V2.Email.Templates.Request.TestRenderEmailTemplate(templateData: templateData)
        )
    }
}
