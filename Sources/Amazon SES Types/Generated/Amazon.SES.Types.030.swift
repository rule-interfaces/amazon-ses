import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetCustomVerificationEmailTemplateResponse: Hashable, Sendable, JSON.Coded {
        @Named("TemplateName")
        public var templateName: String?
        @Named("FromEmailAddress")
        public var fromEmailAddress: String?
        @Named("TemplateSubject")
        public var templateSubject: String?
        @Named("TemplateContent")
        public var templateContent: String?
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?
        @Named("SuccessRedirectionURL")
        public var successRedirectionUrl: String?
        @Named("FailureRedirectionURL")
        public var failureRedirectionUrl: String?

        public init(
            templateName: String? = nil,
            fromEmailAddress: String? = nil,
            templateSubject: String? = nil,
            templateContent: String? = nil,
            tags: [Amazon.SES.Tag]? = nil,
            successRedirectionUrl: String? = nil,
            failureRedirectionUrl: String? = nil
        ) {
            self.templateName = templateName
            self.fromEmailAddress = fromEmailAddress
            self.templateSubject = templateSubject
            self.templateContent = templateContent
            self.tags = tags
            self.successRedirectionUrl = successRedirectionUrl
            self.failureRedirectionUrl = failureRedirectionUrl
        }
    }
}
