import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RouteDetails: Hashable, Sendable, JSON.Coded {
        @Named("Region")
        public var region: String

        public init(region: String) {
            self.region = region
        }
    }
}
