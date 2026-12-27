import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountDetails: Hashable, Sendable, JSON.Coded {
        @Named("MailType")
        public var mailType: Amazon.SES.AccountDetails.MailType?
        @Named("WebsiteURL")
        public var websiteUrl: String?
        @Named("ContactLanguage")
        public var contactLanguage: Amazon.SES.AccountDetails.ContactLanguage?
        @Named("UseCaseDescription")
        public var useCaseDescription: String?
        @Named("AdditionalContactEmailAddresses")
        public var additionalContactEmailAddresses: [String]?
        @Named("ReviewDetails")
        public var reviewDetails: Amazon.SES.ReviewDetails?

        public init(
            mailType: Amazon.SES.AccountDetails.MailType? = nil,
            websiteUrl: String? = nil,
            contactLanguage: Amazon.SES.AccountDetails.ContactLanguage? = nil,
            useCaseDescription: String? = nil,
            additionalContactEmailAddresses: [String]? = nil,
            reviewDetails: Amazon.SES.ReviewDetails? = nil
        ) {
            self.mailType = mailType
            self.websiteUrl = websiteUrl
            self.contactLanguage = contactLanguage
            self.useCaseDescription = useCaseDescription
            self.additionalContactEmailAddresses = additionalContactEmailAddresses
            self.reviewDetails = reviewDetails
        }
    }
}

extension Amazon.SES.AccountDetails.MailType {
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

extension Amazon.SES.AccountDetails.ContactLanguage {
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

extension Amazon.SES.AccountDetails {
    public enum MailType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case marketing
        case transactional
        case other(String)
    }
}

extension Amazon.SES.AccountDetails {
    public enum ContactLanguage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case en
        case ja
        case other(String)
    }
}

extension Amazon.SES.AccountDetails: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "mailType": mailType as Any,
                "websiteUrl": websiteUrl.map { _ in "hidden" } as Any,
                "contactLanguage": contactLanguage as Any,
                "useCaseDescription": useCaseDescription.map { _ in "hidden" } as Any,
                "additionalContactEmailAddresses": additionalContactEmailAddresses.map { _ in "hidden" } as Any,
                "reviewDetails": reviewDetails as Any,
            ],
            displayStyle: .struct
        )
    }
}
