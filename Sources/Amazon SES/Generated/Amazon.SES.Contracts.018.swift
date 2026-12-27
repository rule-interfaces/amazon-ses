public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func listContacts(
                contactListName: String,
                _ request: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.Request.ListContacts
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListContactsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.ListContacts: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/contact-lists"
        \.contactListName
        "contacts/list"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.Request.ListContacts.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContacts: Hashable, Sendable, JSON.Coded {
        @Named("Filter")
        public var filter: Amazon.SES.ListContactsFilter?
        @Named("PageSize")
        public var pageSize: Int32?
        @Named("NextToken")
        public var nextToken: String?
        @Named("AttributesToGet")
        public var attributesToGet: [String]?

        public init(filter: Amazon.SES.ListContactsFilter? = nil, pageSize: Int32? = nil, nextToken: String? = nil, attributesToGet: [String]? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.nextToken = nextToken
            self.attributesToGet = attributesToGet
        }
    }
}
