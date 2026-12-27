import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContactsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Contacts")
        public var contacts: [Amazon.SES.Contact]?
        @Named("NextToken")
        public var nextToken: String?

        public init(contacts: [Amazon.SES.Contact]? = nil, nextToken: String? = nil) {
            self.contacts = contacts
            self.nextToken = nextToken
        }
    }
}
