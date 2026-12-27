import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopicFilter: Hashable, Sendable, JSON.Coded {
        @Named("TopicName")
        public var topicName: String?
        @Named("UseDefaultIfPreferenceUnavailable")
        public var useDefaultIfPreferenceUnavailable: Bool?

        public init(topicName: String? = nil, useDefaultIfPreferenceUnavailable: Bool? = nil) {
            self.topicName = topicName
            self.useDefaultIfPreferenceUnavailable = useDefaultIfPreferenceUnavailable
        }
    }
}
