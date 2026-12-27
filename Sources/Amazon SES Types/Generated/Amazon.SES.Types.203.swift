import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactAttributeExistenceExpression: Hashable, Sendable, JSON.Coded {
        @Named("AttributeName")
        public var attributeName: String
        @Named("Operator")
        public var `operator`: Amazon.SES.ContactAttributeExistenceExpression.Operator

        public init(attributeName: String, operator: Amazon.SES.ContactAttributeExistenceExpression.Operator) {
            self.attributeName = attributeName
            self.`operator` = `operator`
        }
    }
}

extension Amazon.SES.ContactAttributeExistenceExpression.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EXISTS": .exists
            case "NOT_EXISTS": .notExists
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exists: "EXISTS"
        case .notExists: "NOT_EXISTS"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ContactAttributeExistenceExpression {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exists
        case notExists
        case other(String)
    }
}
