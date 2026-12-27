import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactAttributeFilterGroup: Hashable, Sendable, JSON.Coded {
        @Named("LogicalOperator")
        public var logicalOperator: Amazon.SES.ContactAttributeFilterGroup.LogicalOperator
        @Named("Expressions")
        public var expressions: [Amazon.SES.ContactAttributeExpression]

        public init(logicalOperator: Amazon.SES.ContactAttributeFilterGroup.LogicalOperator, expressions: [Amazon.SES.ContactAttributeExpression]) {
            self.logicalOperator = logicalOperator
            self.expressions = expressions
        }
    }
}

extension Amazon.SES.ContactAttributeFilterGroup.LogicalOperator {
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

extension Amazon.SES.ContactAttributeFilterGroup {
    public enum LogicalOperator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case and
        case or
        case other(String)
    }
}
