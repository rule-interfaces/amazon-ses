import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactAttributeBooleanExpression: Hashable, Sendable, JSON.Coded {
        @Named("AttributeName")
        public var attributeName: String
        @Named("Operator")
        public var `operator`: Amazon.SES.ContactAttributeBooleanExpression.Operator

        public init(attributeName: String, operator: Amazon.SES.ContactAttributeBooleanExpression.Operator) {
            self.attributeName = attributeName
            self.`operator` = `operator`
        }
    }
}

extension Amazon.SES.ContactAttributeBooleanExpression.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IS_TRUE": .isTrue
            case "IS_FALSE": .isFalse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .isTrue: "IS_TRUE"
        case .isFalse: "IS_FALSE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ContactAttributeBooleanExpression {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case isTrue
        case isFalse
        case other(String)
    }
}
