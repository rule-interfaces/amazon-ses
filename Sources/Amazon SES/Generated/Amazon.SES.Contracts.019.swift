public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.ContactLists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contacts: Contacts.Interface, Sendable {
        public protocol Interface {
            var list: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List { get }
            func createContact(contactListName: String, _ request: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact) async throws(Amazon.SES.Failure)
            func getContact(contactListName: String, emailAddress: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetContactResponse
            func updateContact(contactListName: String, emailAddress: String, _ request: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact) async throws(Amazon.SES.Failure)
            func deleteContact(contactListName: String, emailAddress: String) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.CreateContact: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/contact-lists"
        \.contactListName
        "contacts"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.GetContact: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/contact-lists"
        \.contactListName
        "contacts"
        \.emailAddress
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.UpdateContact: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/contact-lists"
        \.contactListName
        "contacts"
        \.emailAddress
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.DeleteContact: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/contact-lists"
        \.contactListName
        "contacts"
        \.emailAddress
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContact: Hashable, Sendable, JSON.Coded {
        @Named("EmailAddress")
        public var emailAddress: String
        @Named("TopicPreferences")
        public var topicPreferences: [Amazon.SES.TopicPreference]?
        @Named("UnsubscribeAll")
        public var unsubscribeAll: Bool?
        @Named("AttributesData")
        public var attributesData: String?
        @Named("DefaultSubscriptionStatus")
        public var defaultSubscriptionStatus: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact.DefaultSubscriptionStatus?

        public init(
            emailAddress: String,
            topicPreferences: [Amazon.SES.TopicPreference]? = nil,
            unsubscribeAll: Bool? = nil,
            attributesData: String? = nil,
            defaultSubscriptionStatus: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact.DefaultSubscriptionStatus? = nil
        ) {
            self.emailAddress = emailAddress
            self.topicPreferences = topicPreferences
            self.unsubscribeAll = unsubscribeAll
            self.attributesData = attributesData
            self.defaultSubscriptionStatus = defaultSubscriptionStatus
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateContact: Hashable, Sendable, JSON.Coded {
        @Named("TopicPreferences")
        public var topicPreferences: [Amazon.SES.TopicPreference]?
        @Named("UnsubscribeAll")
        public var unsubscribeAll: Bool?
        @Named("AttributesData")
        public var attributesData: String?
        @Named("DefaultSubscriptionStatus")
        public var defaultSubscriptionStatus: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact.DefaultSubscriptionStatus?

        public init(
            topicPreferences: [Amazon.SES.TopicPreference]? = nil,
            unsubscribeAll: Bool? = nil,
            attributesData: String? = nil,
            defaultSubscriptionStatus: AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact.DefaultSubscriptionStatus? = nil
        ) {
            self.topicPreferences = topicPreferences
            self.unsubscribeAll = unsubscribeAll
            self.attributesData = attributesData
            self.defaultSubscriptionStatus = defaultSubscriptionStatus
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact.DefaultSubscriptionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INHERIT": .inherit
            case "OPT_OUT": .optOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inherit: "INHERIT"
        case .optOut: "OPT_OUT"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact {
    public enum DefaultSubscriptionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case optOut
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "emailAddress": emailAddress as Any,
                "topicPreferences": topicPreferences as Any,
                "unsubscribeAll": unsubscribeAll as Any,
                "attributesData": attributesData.map { _ in "hidden" } as Any,
                "defaultSubscriptionStatus": defaultSubscriptionStatus as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact.DefaultSubscriptionStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INHERIT": .inherit
            case "OPT_OUT": .optOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inherit: "INHERIT"
        case .optOut: "OPT_OUT"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact {
    public enum DefaultSubscriptionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case optOut
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "topicPreferences": topicPreferences as Any,
                "unsubscribeAll": unsubscribeAll as Any,
                "attributesData": attributesData.map { _ in "hidden" } as Any,
                "defaultSubscriptionStatus": defaultSubscriptionStatus as Any,
            ],
            displayStyle: .struct
        )
    }
}
