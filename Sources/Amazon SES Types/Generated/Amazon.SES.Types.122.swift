import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactAttributesSchemaDetail: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: Amazon.SES.ContactAttributesSchemaDetail.TypeValue
        @Named("Status")
        public var status: Amazon.SES.ContactAttributesSchemaDetail.Status

        public init(type: Amazon.SES.ContactAttributesSchemaDetail.TypeValue, status: Amazon.SES.ContactAttributesSchemaDetail.Status) {
            self.type = type
            self.status = status
        }
    }
}

extension Amazon.SES.ContactAttributesSchemaDetail.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STRING": .string
            case "NUMBER": .number
            case "BOOLEAN": .boolean
            case "DATE": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "STRING"
        case .number: "NUMBER"
        case .boolean: "BOOLEAN"
        case .date: "DATE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ContactAttributesSchemaDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "ACTIVE": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .active: "ACTIVE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ContactAttributesSchemaDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case date
        case other(String)
    }
}

extension Amazon.SES.ContactAttributesSchemaDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case other(String)
    }
}
