import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplacementEmailContent: Hashable, Sendable, JSON.Coded {
        @Named("ReplacementTemplate")
        public var replacementTemplate: Amazon.SES.ReplacementTemplate?

        public init(replacementTemplate: Amazon.SES.ReplacementTemplate? = nil) {
            self.replacementTemplate = replacementTemplate
        }
    }
}
