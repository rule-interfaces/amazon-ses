import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailTemplateContent: Hashable, Sendable, JSON.Coded {
        @Named("Subject")
        public var subject: String?
        @Named("Text")
        public var text: String?
        @Named("Html")
        public var html: String?

        public init(subject: String? = nil, text: String? = nil, html: String? = nil) {
            self.subject = subject
            self.text = text
            self.html = html
        }
    }
}
