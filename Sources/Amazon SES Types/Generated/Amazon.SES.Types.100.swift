import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricDataResult: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String?
        @Named("Timestamps")
        public var timestamps: [Double]?
        @Named("Values")
        public var values: [Int64]?

        public init(id: String? = nil, timestamps: [Double]? = nil, values: [Int64]? = nil) {
            self.id = id
            self.timestamps = timestamps
            self.values = values
        }
    }
}
