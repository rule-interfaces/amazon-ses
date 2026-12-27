import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkEmailContent: Hashable, Sendable, JSON.Coded {
        @Named("Template")
        public var template: Amazon.SES.Template?

        public init(template: Amazon.SES.Template? = nil) {
            self.template = template
        }
    }
}
