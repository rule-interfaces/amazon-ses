import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailContent: Hashable, Sendable, JSON.Coded {
        @Named("Simple")
        public var simple: Amazon.SES.Message?
        @Named("Raw")
        public var raw: Amazon.SES.RawMessage?
        @Named("Template")
        public var template: Amazon.SES.Template?

        public init(simple: Amazon.SES.Message? = nil, raw: Amazon.SES.RawMessage? = nil, template: Amazon.SES.Template? = nil) {
            self.simple = simple
            self.raw = raw
            self.template = template
        }
    }
}
