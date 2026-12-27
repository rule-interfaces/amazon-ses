public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Templates: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email {
    public var templates: Amazon.SES.Path.V2.Email.Templates { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Templates {
    public func listEmailTemplates(nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListEmailTemplatesResponse {
        try await self.contract.v2.email.templates.listEmailTemplates(AmazonSESContracts.API.V2.Email.Templates.Request.ListEmailTemplatesQuery(nextToken: nextToken, pageSize: pageSize))
    }

    public func createEmailTemplate(templateName: String, templateContent: Amazon.SES.EmailTemplateContent, tags: [Amazon.SES.Tag]? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.templates.createEmailTemplate(
            AmazonSESContracts.API.V2.Email.Templates.Request.CreateEmailTemplate(templateName: templateName, templateContent: templateContent, tags: tags)
        )
    }
}
