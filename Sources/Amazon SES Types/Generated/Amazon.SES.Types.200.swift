import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactAttributeNumberExpression: Hashable, Sendable, JSON.Coded {
        @Named("AttributeName")
        public var attributeName: String
        @Named("Operator")
        public var `operator`: Amazon.SES.ContactAttributeNumberExpression.Operator
        @Named("Values")
        public var values: [Double]?
        @Named("Value")
        public var value: Double?

        public init(attributeName: String, operator: Amazon.SES.ContactAttributeNumberExpression.Operator, values: [Double]? = nil, value: Double? = nil) {
            self.attributeName = attributeName
            self.`operator` = `operator`
            self.values = values
            self.value = value
        }
    }
}

extension Amazon.SES.ContactAttributeNumberExpression.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EQUALS": .equals
            case "NOT_EQUALS": .notEquals
            case "GREATER_THAN": .greaterThan
            case "GREATER_THAN_OR_EQUAL": .greaterThanOrEqual
            case "LESS_THAN": .lessThan
            case "LESS_THAN_OR_EQUAL": .lessThanOrEqual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "EQUALS"
        case .notEquals: "NOT_EQUALS"
        case .greaterThan: "GREATER_THAN"
        case .greaterThanOrEqual: "GREATER_THAN_OR_EQUAL"
        case .lessThan: "LESS_THAN"
        case .lessThanOrEqual: "LESS_THAN_OR_EQUAL"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ContactAttributeNumberExpression {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case notEquals
        case greaterThan
        case greaterThanOrEqual
        case lessThan
        case lessThanOrEqual
        case other(String)
    }
}

extension Amazon.SES.ContactAttributeNumberExpression: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "attributeName": attributeName as Any,
                "operator": `operator` as Any,
                "values": values.map { _ in "hidden" } as Any,
                "value": value.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
