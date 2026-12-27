import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        @Named("Data")
        public var data: String
        @Named("Charset")
        public var charset: String?

        public init(data: String, charset: String? = nil) {
            self.data = data
            self.charset = charset
        }
    }
}
