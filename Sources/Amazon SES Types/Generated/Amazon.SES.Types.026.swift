import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContactListsResponse: Hashable, Sendable, JSON.Coded {
        @Named("ContactLists")
        public var contactLists: [Amazon.SES.ContactList]?
        @Named("NextToken")
        public var nextToken: String?

        public init(contactLists: [Amazon.SES.ContactList]? = nil, nextToken: String? = nil) {
            self.contactLists = contactLists
            self.nextToken = nextToken
        }
    }
}
