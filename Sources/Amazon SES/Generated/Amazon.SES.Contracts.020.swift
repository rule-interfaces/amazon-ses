public import Amazon_SES_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContactLists: ContactLists.Interface, Sendable {
        public protocol Interface {
            var contacts: AmazonSESContracts.API.V2.Email.ContactLists.Contacts { get }
            func listContactLists(_ query: AmazonSESContracts.API.V2.Email.ContactLists.Request.ListContactListsQuery) async throws(Amazon.SES.Failure) -> Amazon.SES.ListContactListsResponse
            func createContactList(_ request: AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList) async throws(Amazon.SES.Failure)
            func getContactList(contactListName: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetContactListResponse
            func updateContactList(contactListName: String, _ request: AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList) async throws(Amazon.SES.Failure)
            func deleteContactList(contactListName: String) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ContactLists.ListContactLists: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/contact-lists"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.ContactLists.Request.ListContactListsQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.CreateContactList: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/contact-lists"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.GetContactList: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/contact-lists"
        \.contactListName
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.UpdateContactList: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/contact-lists"
        \.contactListName
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.DeleteContactList: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/contact-lists"
        \.contactListName
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListContactListsQuery: Hashable, Sendable, Form.Coded {
        @Named("PageSize")
        public var pageSize: Int32?
        @Named("NextToken")
        public var nextToken: String?

        public init(pageSize: Int32? = nil, nextToken: String? = nil) {
            self.pageSize = pageSize
            self.nextToken = nextToken
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContactList: Hashable, Sendable, JSON.Coded {
        @Named("ContactListName")
        public var contactListName: String
        @Named("Topics")
        public var topics: [Amazon.SES.Topic]?
        @Named("Description")
        public var description: String?
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?
        @Named("AttributesSchema")
        public var attributesSchema: [String: AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList.AttributesSchema]?

        public init(
            contactListName: String,
            topics: [Amazon.SES.Topic]? = nil,
            description: String? = nil,
            tags: [Amazon.SES.Tag]? = nil,
            attributesSchema: [String: AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList.AttributesSchema]? = nil
        ) {
            self.contactListName = contactListName
            self.topics = topics
            self.description = description
            self.tags = tags
            self.attributesSchema = attributesSchema
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateContactList: Hashable, Sendable, JSON.Coded {
        @Named("Topics")
        public var topics: [Amazon.SES.Topic]?
        @Named("Description")
        public var description: String?
        @Named("AttributesSchema")
        public var attributesSchema: [String: AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList.AttributesSchema]?

        public init(
            topics: [Amazon.SES.Topic]? = nil,
            description: String? = nil,
            attributesSchema: [String: AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList.AttributesSchema]? = nil
        ) {
            self.topics = topics
            self.description = description
            self.attributesSchema = attributesSchema
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList.AttributesSchema {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "NUMBER": .number
            case "BOOLEAN": .boolean
            case "DATE": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .number: "NUMBER"
        case .boolean: "BOOLEAN"
        case .date: "DATE"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList {
    public enum AttributesSchema: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case date
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList.AttributesSchema {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "NUMBER": .number
            case "BOOLEAN": .boolean
            case "DATE": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .number: "NUMBER"
        case .boolean: "BOOLEAN"
        case .date: "DATE"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList {
    public enum AttributesSchema: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case date
        case other(String)
    }
}
