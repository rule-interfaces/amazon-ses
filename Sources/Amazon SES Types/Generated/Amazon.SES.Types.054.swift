import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestRenderEmailTemplateResponse: Hashable, Sendable, JSON.Coded {
        @Named("RenderedTemplate")
        public var renderedTemplate: String

        public init(renderedTemplate: String) {
            self.renderedTemplate = renderedTemplate
        }
    }
}
