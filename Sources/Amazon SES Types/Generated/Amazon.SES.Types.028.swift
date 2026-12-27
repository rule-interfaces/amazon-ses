import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetContactListResponse: Hashable, Sendable, JSON.Coded {
        @Named("ContactListName")
        public var contactListName: String?
        @Named("Topics")
        public var topics: [Amazon.SES.Topic]?
        @Named("Description")
        public var description: String?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?
        @Named("AttributesSchemaDetails")
        public var attributesSchemaDetails: [String: Amazon.SES.ContactAttributesSchemaDetail]?

        public init(
            contactListName: String? = nil,
            topics: [Amazon.SES.Topic]? = nil,
            description: String? = nil,
            createdTimestamp: Double? = nil,
            lastUpdatedTimestamp: Double? = nil,
            tags: [Amazon.SES.Tag]? = nil,
            attributesSchemaDetails: [String: Amazon.SES.ContactAttributesSchemaDetail]? = nil
        ) {
            self.contactListName = contactListName
            self.topics = topics
            self.description = description
            self.createdTimestamp = createdTimestamp
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
            self.tags = tags
            self.attributesSchemaDetails = attributesSchemaDetails
        }
    }
}
