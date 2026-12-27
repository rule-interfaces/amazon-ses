import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationSetListManagementOptions: Hashable, Sendable, JSON.Coded {
        @Named("ContactListName")
        public var contactListName: String
        @Named("TopicName")
        public var topicName: String?

        public init(contactListName: String, topicName: String? = nil) {
            self.contactListName = contactListName
            self.topicName = topicName
        }
    }
}
