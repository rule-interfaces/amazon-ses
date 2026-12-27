import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactAttributeFilter: Hashable, Sendable, JSON.Coded {
        @Named("LogicalOperator")
        public var logicalOperator: Amazon.SES.ContactAttributeFilter.LogicalOperator
        @Named("FilterGroups")
        public var filterGroups: [Amazon.SES.ContactAttributeFilterGroup]

        public init(logicalOperator: Amazon.SES.ContactAttributeFilter.LogicalOperator, filterGroups: [Amazon.SES.ContactAttributeFilterGroup]) {
            self.logicalOperator = logicalOperator
            self.filterGroups = filterGroups
        }
    }
}

extension Amazon.SES.ContactAttributeFilter.LogicalOperator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AND": .and
            case "OR": .or
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .and: "AND"
        case .or: "OR"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ContactAttributeFilter {
    public enum LogicalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
