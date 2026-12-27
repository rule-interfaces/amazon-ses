import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Body: Hashable, Sendable, JSON.Coded {
        @Named("Text")
        public var text: Amazon.SES.Content?
        @Named("Html")
        public var html: Amazon.SES.Content?

        public init(text: Amazon.SES.Content? = nil, html: Amazon.SES.Content? = nil) {
            self.text = text
            self.html = html
        }
    }
}
