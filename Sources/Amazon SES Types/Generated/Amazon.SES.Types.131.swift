import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IspPlacement: Hashable, Sendable, JSON.Coded {
        @Named("IspName")
        public var ispName: String?
        @Named("PlacementStatistics")
        public var placementStatistics: Amazon.SES.PlacementStatistics?

        public init(ispName: String? = nil, placementStatistics: Amazon.SES.PlacementStatistics? = nil) {
            self.ispName = ispName
            self.placementStatistics = placementStatistics
        }
    }
}
