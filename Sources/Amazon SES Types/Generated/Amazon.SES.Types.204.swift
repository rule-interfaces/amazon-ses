import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bounce: Hashable, Sendable, JSON.Coded {
        @Named("BounceType")
        public var bounceType: Amazon.SES.Bounce.BounceType?
        @Named("BounceSubType")
        public var bounceSubType: String?
        @Named("DiagnosticCode")
        public var diagnosticCode: String?

        public init(bounceType: Amazon.SES.Bounce.BounceType? = nil, bounceSubType: String? = nil, diagnosticCode: String? = nil) {
            self.bounceType = bounceType
            self.bounceSubType = bounceSubType
            self.diagnosticCode = diagnosticCode
        }
    }
}

extension Amazon.SES.Bounce.BounceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNDETERMINED": .undetermined
            case "TRANSIENT": .transient
            case "PERMANENT": .permanent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .undetermined: "UNDETERMINED"
        case .transient: "TRANSIENT"
        case .permanent: "PERMANENT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.Bounce {
    public enum BounceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case undetermined
        case transient
        case permanent
        case other(String)
    }
}
