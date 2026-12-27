import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionListDestination: Hashable, Sendable, JSON.Coded {
        @Named("SuppressionListImportAction")
        public var suppressionListImportAction: Amazon.SES.SuppressionListDestination.SuppressionListImportAction

        public init(suppressionListImportAction: Amazon.SES.SuppressionListDestination.SuppressionListImportAction) {
            self.suppressionListImportAction = suppressionListImportAction
        }
    }
}

extension Amazon.SES.SuppressionListDestination.SuppressionListImportAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETE": .delete
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delete: "DELETE"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.SuppressionListDestination {
    public enum SuppressionListImportAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delete
        case put
        case other(String)
    }
}
