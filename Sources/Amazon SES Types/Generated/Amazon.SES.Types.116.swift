public import JSON

extension Amazon.SES {
    public enum SigningScheme: Hashable, Sendable, JSON.Coded {
        indirect case defaultScheme(JSON)
        indirect case smimeScheme(Amazon.SES.SmimeSigningScheme)
        case other(JSON)
    }
}

extension Amazon.SES.SigningScheme {
    public static var coder: Amazon.SES.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.SES.has(json, ["DefaultScheme"]) { return .defaultScheme(try JSON.coder.parse(json: json["DefaultScheme"])) }
                if Amazon.SES.has(json, ["SmimeScheme"]) { return .smimeScheme(try Amazon.SES.SmimeSigningScheme.coder.parse(json: json["SmimeScheme"])) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .defaultScheme(let value): .object([("DefaultScheme", try JSON.coder.json(value))])
                case .smimeScheme(let value): .object([("SmimeScheme", try Amazon.SES.SmimeSigningScheme.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
