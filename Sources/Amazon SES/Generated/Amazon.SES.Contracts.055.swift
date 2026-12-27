public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Details: Details.Interface, Sendable {
        public protocol Interface {
            func putAccountDetails(_ request: AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Details: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Account.Details.PutAccountDetails: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/account/details"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Details {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Account.Details.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAccountDetails: Hashable, Sendable, JSON.Coded {
        @Named("MailType")
        public var mailType: AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.MailType
        @Named("WebsiteURL")
        public var websiteUrl: String
        @Named("ContactLanguage")
        public var contactLanguage: AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.ContactLanguage?
        @Named("UseCaseDescription")
        public var useCaseDescription: String?
        @Named("AdditionalContactEmailAddresses")
        public var additionalContactEmailAddresses: [String]?
        @Named("ProductionAccessEnabled")
        public var productionAccessEnabled: Bool?

        public init(
            mailType: AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.MailType,
            websiteUrl: String,
            contactLanguage: AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.ContactLanguage? = nil,
            useCaseDescription: String? = nil,
            additionalContactEmailAddresses: [String]? = nil,
            productionAccessEnabled: Bool? = nil
        ) {
            self.mailType = mailType
            self.websiteUrl = websiteUrl
            self.contactLanguage = contactLanguage
            self.useCaseDescription = useCaseDescription
            self.additionalContactEmailAddresses = additionalContactEmailAddresses
            self.productionAccessEnabled = productionAccessEnabled
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.MailType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MARKETING": .marketing
            case "TRANSACTIONAL": .transactional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .marketing: "MARKETING"
        case .transactional: "TRANSACTIONAL"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.ContactLanguage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EN": .en
            case "JA": .ja
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .en: "EN"
        case .ja: "JA"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails {
    public enum MailType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case marketing
        case transactional
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails {
    public enum ContactLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case ja
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "mailType": mailType as Any,
                "websiteUrl": "hidden",
                "contactLanguage": contactLanguage as Any,
                "useCaseDescription": useCaseDescription.map { _ in "hidden" } as Any,
                "additionalContactEmailAddresses": additionalContactEmailAddresses.map { _ in "hidden" } as Any,
                "productionAccessEnabled": productionAccessEnabled as Any,
            ],
            displayStyle: .struct
        )
    }
}
