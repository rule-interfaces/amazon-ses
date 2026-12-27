import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetContactResponse: Hashable, Sendable, JSON.Coded {
        @Named("ContactListName")
        public var contactListName: String?
        @Named("EmailAddress")
        public var emailAddress: String?
        @Named("TopicPreferences")
        public var topicPreferences: [Amazon.SES.TopicPreference]?
        @Named("TopicDefaultPreferences")
        public var topicDefaultPreferences: [Amazon.SES.TopicPreference]?
        @Named("UnsubscribeAll")
        public var unsubscribeAll: Bool?
        @Named("AttributesData")
        public var attributesData: String?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?
        @Named("ContactExpiryTime")
        public var contactExpiryTime: Double?
        @Named("DefaultSubscriptionStatus")
        public var defaultSubscriptionStatus: Amazon.SES.GetContactResponse.DefaultSubscriptionStatus?

        public init(
            contactListName: String? = nil,
            emailAddress: String? = nil,
            topicPreferences: [Amazon.SES.TopicPreference]? = nil,
            topicDefaultPreferences: [Amazon.SES.TopicPreference]? = nil,
            unsubscribeAll: Bool? = nil,
            attributesData: String? = nil,
            createdTimestamp: Double? = nil,
            lastUpdatedTimestamp: Double? = nil,
            contactExpiryTime: Double? = nil,
            defaultSubscriptionStatus: Amazon.SES.GetContactResponse.DefaultSubscriptionStatus? = nil
        ) {
            self.contactListName = contactListName
            self.emailAddress = emailAddress
            self.topicPreferences = topicPreferences
            self.topicDefaultPreferences = topicDefaultPreferences
            self.unsubscribeAll = unsubscribeAll
            self.attributesData = attributesData
            self.createdTimestamp = createdTimestamp
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
            self.contactExpiryTime = contactExpiryTime
            self.defaultSubscriptionStatus = defaultSubscriptionStatus
        }
    }
}

extension Amazon.SES.GetContactResponse.DefaultSubscriptionStatus {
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

extension Amazon.SES.GetContactResponse {
    public enum DefaultSubscriptionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case optOut
        case other(String)
    }
}

extension Amazon.SES.GetContactResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "contactListName": contactListName as Any,
                "emailAddress": emailAddress as Any,
                "topicPreferences": topicPreferences as Any,
                "topicDefaultPreferences": topicDefaultPreferences as Any,
                "unsubscribeAll": unsubscribeAll as Any,
                "attributesData": attributesData.map { _ in "hidden" } as Any,
                "createdTimestamp": createdTimestamp as Any,
                "lastUpdatedTimestamp": lastUpdatedTimestamp as Any,
                "contactExpiryTime": contactExpiryTime as Any,
                "defaultSubscriptionStatus": defaultSubscriptionStatus as Any,
            ],
            displayStyle: .struct
        )
    }
}
