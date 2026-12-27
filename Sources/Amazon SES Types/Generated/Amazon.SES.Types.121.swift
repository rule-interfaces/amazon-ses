import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactList: Hashable, Sendable, JSON.Coded {
        @Named("ContactListName")
        public var contactListName: String?
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?

        public init(contactListName: String? = nil, lastUpdatedTimestamp: Double? = nil) {
            self.contactListName = contactListName
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
        }
    }
}
