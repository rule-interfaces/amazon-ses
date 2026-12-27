import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWatchDestination: Hashable, Sendable, JSON.Coded {
        @Named("DimensionConfigurations")
        public var dimensionConfigurations: [Amazon.SES.CloudWatchDimensionConfiguration]

        public init(dimensionConfigurations: [Amazon.SES.CloudWatchDimensionConfiguration]) {
            self.dimensionConfigurations = dimensionConfigurations
        }
    }
}
