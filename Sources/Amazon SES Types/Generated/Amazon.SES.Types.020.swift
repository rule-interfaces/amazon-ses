public import JSON

extension Amazon.SES {
    public enum ContactListOptions: Hashable, Sendable, JSON.Coded {
        indirect case noContactListOptions(JSON)
        indirect case listManagementOptions(Amazon.SES.ConfigurationSetListManagementOptions)
        case other(JSON)
    }
}

extension Amazon.SES.ContactListOptions {
    public static var coder: Amazon.SES.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if Amazon.SES.has(json, ["NoContactListOptions"]) { return .noContactListOptions(try JSON.coder.parse(json: json["NoContactListOptions"])) }
                if Amazon.SES.has(json, ["ListManagementOptions"]) {
                    return .listManagementOptions(try Amazon.SES.ConfigurationSetListManagementOptions.coder.parse(json: json["ListManagementOptions"]))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .noContactListOptions(let value): .object([("NoContactListOptions", try JSON.coder.json(value))])
                case .listManagementOptions(let value): .object([("ListManagementOptions", try Amazon.SES.ConfigurationSetListManagementOptions.coder.json(value))])
                case .other(let value): value
                }
            }
        )
    }
}
