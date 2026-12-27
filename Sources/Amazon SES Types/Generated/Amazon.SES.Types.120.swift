import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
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
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?
        @Named("ContactExpiryTime")
        public var contactExpiryTime: Double?
        @Named("DefaultSubscriptionStatus")
        public var defaultSubscriptionStatus: Amazon.SES.Contact.DefaultSubscriptionStatus?

        public init(
            emailAddress: String? = nil,
            topicPreferences: [Amazon.SES.TopicPreference]? = nil,
            topicDefaultPreferences: [Amazon.SES.TopicPreference]? = nil,
            unsubscribeAll: Bool? = nil,
            attributesData: String? = nil,
            lastUpdatedTimestamp: Double? = nil,
            contactExpiryTime: Double? = nil,
            defaultSubscriptionStatus: Amazon.SES.Contact.DefaultSubscriptionStatus? = nil
        ) {
            self.emailAddress = emailAddress
            self.topicPreferences = topicPreferences
            self.topicDefaultPreferences = topicDefaultPreferences
            self.unsubscribeAll = unsubscribeAll
            self.attributesData = attributesData
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
            self.contactExpiryTime = contactExpiryTime
            self.defaultSubscriptionStatus = defaultSubscriptionStatus
        }
    }
}

extension Amazon.SES.Contact.DefaultSubscriptionStatus {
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

extension Amazon.SES.Contact {
    public enum DefaultSubscriptionStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inherit
        case optOut
        case other(String)
    }
}

extension Amazon.SES.Contact: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "emailAddress": emailAddress as Any,
                "topicPreferences": topicPreferences as Any,
                "topicDefaultPreferences": topicDefaultPreferences as Any,
                "unsubscribeAll": unsubscribeAll as Any,
                "attributesData": attributesData.map { _ in "hidden" } as Any,
                "lastUpdatedTimestamp": lastUpdatedTimestamp as Any,
                "contactExpiryTime": contactExpiryTime as Any,
                "defaultSubscriptionStatus": defaultSubscriptionStatus as Any,
            ],
            displayStyle: .struct
        )
    }
}
