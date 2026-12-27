import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageHeader: Hashable, Sendable, JSON.Coded {
        @Named("Name")
        public var name: String
        @Named("Value")
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}
