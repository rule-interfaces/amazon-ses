public import JSON

extension Amazon.SES {
    public enum ContactAttributeExpression: Hashable, Sendable, JSON.Coded {
        indirect case stringExpression(Amazon.SES.ContactAttributeStringExpression)
        indirect case numberExpression(Amazon.SES.ContactAttributeNumberExpression)
        indirect case booleanExpression(Amazon.SES.ContactAttributeBooleanExpression)
        indirect case dateExpression(Amazon.SES.ContactAttributeDateExpression)
        indirect case existenceExpression(Amazon.SES.ContactAttributeExistenceExpression)
        case other(JSON)
    }
}

extension Amazon.SES.ContactAttributeExpression {
    public static var coder: Amazon.SES.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.SES.has(json, ["StringExpression"]) { return .stringExpression(try Amazon.SES.ContactAttributeStringExpression.coder.parse(json: json["StringExpression"])) }
                if Amazon.SES.has(json, ["NumberExpression"]) { return .numberExpression(try Amazon.SES.ContactAttributeNumberExpression.coder.parse(json: json["NumberExpression"])) }
                if Amazon.SES.has(json, ["BooleanExpression"]) { return .booleanExpression(try Amazon.SES.ContactAttributeBooleanExpression.coder.parse(json: json["BooleanExpression"])) }
                if Amazon.SES.has(json, ["DateExpression"]) { return .dateExpression(try Amazon.SES.ContactAttributeDateExpression.coder.parse(json: json["DateExpression"])) }
                if Amazon.SES.has(json, ["ExistenceExpression"]) { return .existenceExpression(try Amazon.SES.ContactAttributeExistenceExpression.coder.parse(json: json["ExistenceExpression"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .stringExpression(let value): .object([("StringExpression", try Amazon.SES.ContactAttributeStringExpression.coder.json(value))])
                case .numberExpression(let value): .object([("NumberExpression", try Amazon.SES.ContactAttributeNumberExpression.coder.json(value))])
                case .booleanExpression(let value): .object([("BooleanExpression", try Amazon.SES.ContactAttributeBooleanExpression.coder.json(value))])
                case .dateExpression(let value): .object([("DateExpression", try Amazon.SES.ContactAttributeDateExpression.coder.json(value))])
                case .existenceExpression(let value): .object([("ExistenceExpression", try Amazon.SES.ContactAttributeExistenceExpression.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
