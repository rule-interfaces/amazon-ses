import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListContactsFilter: Hashable, Sendable, JSON.Coded {
        @Named("FilteredStatus")
        public var filteredStatus: Amazon.SES.ListContactsFilter.FilteredStatus?
        @Named("TopicFilter")
        public var topicFilter: Amazon.SES.TopicFilter?
        @Named("AttributeFilter")
        public var attributeFilter: Amazon.SES.ContactAttributeFilter?

        public init(filteredStatus: Amazon.SES.ListContactsFilter.FilteredStatus? = nil, topicFilter: Amazon.SES.TopicFilter? = nil, attributeFilter: Amazon.SES.ContactAttributeFilter? = nil) {
            self.filteredStatus = filteredStatus
            self.topicFilter = topicFilter
            self.attributeFilter = attributeFilter
        }
    }
}

extension Amazon.SES.ListContactsFilter.FilteredStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPT_IN": .optIn
            case "OPT_OUT": .optOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .optIn: "OPT_IN"
        case .optOut: "OPT_OUT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ListContactsFilter {
    public enum FilteredStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case optIn
        case optOut
        case other(String)
    }
}
