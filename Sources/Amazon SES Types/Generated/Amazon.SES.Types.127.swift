import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Template: Hashable, Sendable, JSON.Coded {
        @Named("TemplateName")
        public var templateName: String?
        @Named("TemplateArn")
        public var templateArn: String?
        @Named("TemplateContent")
        public var templateContent: Amazon.SES.EmailTemplateContent?
        @Named("TemplateData")
        public var templateData: String?
        @Named("Headers")
        public var headers: [Amazon.SES.MessageHeader]?
        @Named("Attachments")
        public var attachments: [Amazon.SES.Attachment]?

        public init(
            templateName: String? = nil,
            templateArn: String? = nil,
            templateContent: Amazon.SES.EmailTemplateContent? = nil,
            templateData: String? = nil,
            headers: [Amazon.SES.MessageHeader]? = nil,
            attachments: [Amazon.SES.Attachment]? = nil
        ) {
            self.templateName = templateName
            self.templateArn = templateArn
            self.templateContent = templateContent
            self.templateData = templateData
            self.headers = headers
            self.attachments = attachments
        }
    }
}
