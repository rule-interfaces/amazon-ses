import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        @Named("RoutesDetails")
        public var routesDetails: [Amazon.SES.RouteDetails]

        public init(routesDetails: [Amazon.SES.RouteDetails]) {
            self.routesDetails = routesDetails
        }
    }
}
