import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEmailTemplatesResponse: Hashable, Sendable, JSON.Coded {
        @Named("TemplatesMetadata")
        public var templatesMetadata: [Amazon.SES.EmailTemplateMetadata]?
        @Named("NextToken")
        public var nextToken: String?

        public init(templatesMetadata: [Amazon.SES.EmailTemplateMetadata]? = nil, nextToken: String? = nil) {
            self.templatesMetadata = templatesMetadata
            self.nextToken = nextToken
        }
    }
}
