import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWatchDimensionConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("DimensionName")
        public var dimensionName: String
        @Named("DimensionValueSource")
        public var dimensionValueSource: Amazon.SES.CloudWatchDimensionConfiguration.DimensionValueSource
        @Named("DefaultDimensionValue")
        public var defaultDimensionValue: String

        public init(dimensionName: String, dimensionValueSource: Amazon.SES.CloudWatchDimensionConfiguration.DimensionValueSource, defaultDimensionValue: String) {
            self.dimensionName = dimensionName
            self.dimensionValueSource = dimensionValueSource
            self.defaultDimensionValue = defaultDimensionValue
        }
    }
}

extension Amazon.SES.CloudWatchDimensionConfiguration.DimensionValueSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MESSAGE_TAG": .messageTag
            case "EMAIL_HEADER": .emailHeader
            case "LINK_TAG": .linkTag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .messageTag: "MESSAGE_TAG"
        case .emailHeader: "EMAIL_HEADER"
        case .linkTag: "LINK_TAG"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.CloudWatchDimensionConfiguration {
    public enum DimensionValueSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case messageTag
        case emailHeader
        case linkTag
        case other(String)
    }
}
