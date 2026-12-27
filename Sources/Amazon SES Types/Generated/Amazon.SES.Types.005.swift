import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportDestination: Hashable, Sendable, JSON.Coded {
        @Named("DataFormat")
        public var dataFormat: Amazon.SES.ExportDestination.DataFormat
        @Named("S3Url")
        public var s3Url: String?

        public init(dataFormat: Amazon.SES.ExportDestination.DataFormat, s3Url: String? = nil) {
            self.dataFormat = dataFormat
            self.s3Url = s3Url
        }
    }
}

extension Amazon.SES.ExportDestination.DataFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CSV": .csv
            case "JSON": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .csv: "CSV"
        case .json: "JSON"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ExportDestination {
    public enum DataFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csv
        case json
        case other(String)
    }
}
