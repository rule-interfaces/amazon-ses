import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactAttributeStringExpression: Hashable, Sendable, JSON.Coded {
        @Named("AttributeName")
        public var attributeName: String
        @Named("Operator")
        public var `operator`: Amazon.SES.ContactAttributeStringExpression.Operator
        @Named("Values")
        public var values: [String]

        public init(attributeName: String, operator: Amazon.SES.ContactAttributeStringExpression.Operator, values: [String]) {
            self.attributeName = attributeName
            self.`operator` = `operator`
            self.values = values
        }
    }
}

extension Amazon.SES.ContactAttributeStringExpression.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EQUALS": .equals
            case "NOT_EQUALS": .notEquals
            case "CONTAINS": .contains
            case "NOT_CONTAINS": .notContains
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .equals: "EQUALS"
        case .notEquals: "NOT_EQUALS"
        case .contains: "CONTAINS"
        case .notContains: "NOT_CONTAINS"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ContactAttributeStringExpression {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case equals
        case notEquals
        case contains
        case notContains
        case other(String)
    }
}

extension Amazon.SES.ContactAttributeStringExpression: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "attributeName": attributeName as Any,
                "operator": `operator` as Any,
                "values": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
