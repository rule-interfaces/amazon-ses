import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCustomVerificationEmailTemplatesResponse: Hashable, Sendable, JSON.Coded {
        @Named("CustomVerificationEmailTemplates")
        public var customVerificationEmailTemplates: [Amazon.SES.CustomVerificationEmailTemplateMetadata]?
        @Named("NextToken")
        public var nextToken: String?

        public init(customVerificationEmailTemplates: [Amazon.SES.CustomVerificationEmailTemplateMetadata]? = nil, nextToken: String? = nil) {
            self.customVerificationEmailTemplates = customVerificationEmailTemplates
            self.nextToken = nextToken
        }
    }
}
