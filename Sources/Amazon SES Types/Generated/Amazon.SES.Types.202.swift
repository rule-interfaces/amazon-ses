import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactAttributeDateExpression: Hashable, Sendable, JSON.Coded {
        @Named("AttributeName")
        public var attributeName: String
        @Named("Operator")
        public var `operator`: Amazon.SES.ContactAttributeDateExpression.Operator
        @Named("Value")
        public var value: Double

        public init(attributeName: String, operator: Amazon.SES.ContactAttributeDateExpression.Operator, value: Double) {
            self.attributeName = attributeName
            self.`operator` = `operator`
            self.value = value
        }
    }
}

extension Amazon.SES.ContactAttributeDateExpression.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BEFORE": .before
            case "AFTER": .after
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .before: "BEFORE"
        case .after: "AFTER"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ContactAttributeDateExpression {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case before
        case after
        case other(String)
    }
}

extension Amazon.SES.ContactAttributeDateExpression: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "attributeName": attributeName as Any,
                "operator": `operator` as Any,
                "value": "hidden",
            ],
            displayStyle: .struct
        )
    }
}
