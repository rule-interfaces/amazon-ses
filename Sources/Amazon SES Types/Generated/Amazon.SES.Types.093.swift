import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigurationOverrides: Hashable, Sendable, JSON.Coded {
        @Named("Tracking")
        public var tracking: Amazon.SES.TrackingConfigurationOverrides?

        public init(tracking: Amazon.SES.TrackingConfigurationOverrides? = nil) {
            self.tracking = tracking
        }
    }
}
