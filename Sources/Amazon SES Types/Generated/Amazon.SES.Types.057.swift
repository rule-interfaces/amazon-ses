import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportDataSource: Hashable, Sendable, JSON.Coded {
        @Named("S3Url")
        public var s3Url: String
        @Named("DataFormat")
        public var dataFormat: Amazon.SES.ImportDataSource.DataFormat

        public init(s3Url: String, dataFormat: Amazon.SES.ImportDataSource.DataFormat) {
            self.s3Url = s3Url
            self.dataFormat = dataFormat
        }
    }
}

extension Amazon.SES.ImportDataSource.DataFormat {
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

extension Amazon.SES.ImportDataSource {
    public enum DataFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case csv
        case json
        case other(String)
    }
}
