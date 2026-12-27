import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailTemplateMetadata: Hashable, Sendable, JSON.Coded {
        @Named("TemplateName")
        public var templateName: String?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?

        public init(templateName: String? = nil, createdTimestamp: Double? = nil) {
            self.templateName = templateName
            self.createdTimestamp = createdTimestamp
        }
    }
}
