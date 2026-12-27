import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomVerificationEmailTemplateMetadata: Hashable, Sendable, JSON.Coded {
        @Named("TemplateName")
        public var templateName: String?
        @Named("FromEmailAddress")
        public var fromEmailAddress: String?
        @Named("TemplateSubject")
        public var templateSubject: String?
        @Named("SuccessRedirectionURL")
        public var successRedirectionUrl: String?
        @Named("FailureRedirectionURL")
        public var failureRedirectionUrl: String?

        public init(templateName: String? = nil, fromEmailAddress: String? = nil, templateSubject: String? = nil, successRedirectionUrl: String? = nil, failureRedirectionUrl: String? = nil) {
            self.templateName = templateName
            self.fromEmailAddress = fromEmailAddress
            self.templateSubject = templateSubject
            self.successRedirectionUrl = successRedirectionUrl
            self.failureRedirectionUrl = failureRedirectionUrl
        }
    }
}
