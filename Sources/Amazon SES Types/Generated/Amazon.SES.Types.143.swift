import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactListDestination: Hashable, Sendable, JSON.Coded {
        @Named("ContactListName")
        public var contactListName: String
        @Named("ContactListImportAction")
        public var contactListImportAction: Amazon.SES.ContactListDestination.ContactListImportAction
        @Named("EmailAddressValidation")
        public var emailAddressValidation: Amazon.SES.EmailAddressValidation?

        public init(contactListName: String, contactListImportAction: Amazon.SES.ContactListDestination.ContactListImportAction, emailAddressValidation: Amazon.SES.EmailAddressValidation? = nil) {
            self.contactListName = contactListName
            self.contactListImportAction = contactListImportAction
            self.emailAddressValidation = emailAddressValidation
        }
    }
}

extension Amazon.SES.ContactListDestination.ContactListImportAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETE": .delete
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delete: "DELETE"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ContactListDestination {
    public enum ContactListImportAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delete
        case put
        case other(String)
    }
}
