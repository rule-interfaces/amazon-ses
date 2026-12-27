import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportStatistics: Hashable, Sendable, JSON.Coded {
        @Named("ProcessedRecordsCount")
        public var processedRecordsCount: Int32?
        @Named("ExportedRecordsCount")
        public var exportedRecordsCount: Int32?

        public init(processedRecordsCount: Int32? = nil, exportedRecordsCount: Int32? = nil) {
            self.processedRecordsCount = processedRecordsCount
            self.exportedRecordsCount = exportedRecordsCount
        }
    }
}
