import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEmailTemplateResponse: Hashable, Sendable, JSON.Coded {
        @Named("TemplateName")
        public var templateName: String
        @Named("TemplateContent")
        public var templateContent: Amazon.SES.EmailTemplateContent
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?

        public init(templateName: String, templateContent: Amazon.SES.EmailTemplateContent, tags: [Amazon.SES.Tag]? = nil) {
            self.templateName = templateName
            self.templateContent = templateContent
            self.tags = tags
        }
    }
}
