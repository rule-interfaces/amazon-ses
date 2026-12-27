import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplacementTemplate: Hashable, Sendable, JSON.Coded {
        @Named("ReplacementTemplateData")
        public var replacementTemplateData: String?

        public init(replacementTemplateData: String? = nil) {
            self.replacementTemplateData = replacementTemplateData
        }
    }
}
