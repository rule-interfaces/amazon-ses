import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PinpointDestination: Hashable, Sendable, JSON.Coded {
        @Named("ApplicationArn")
        public var applicationArn: String?

        public init(applicationArn: String? = nil) {
            self.applicationArn = applicationArn
        }
    }
}
