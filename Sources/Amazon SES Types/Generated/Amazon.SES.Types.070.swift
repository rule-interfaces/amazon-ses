import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSuppressedDestinationResponse: Hashable, Sendable, JSON.Coded {
        @Named("SuppressedDestination")
        public var suppressedDestination: Amazon.SES.SuppressedDestination

        public init(suppressedDestination: Amazon.SES.SuppressedDestination) {
            self.suppressedDestination = suppressedDestination
        }
    }
}
