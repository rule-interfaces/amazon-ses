import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricsDataSource: Hashable, Sendable, JSON.Coded {
        @Named("Dimensions")
        public var dimensions: [String: [String]]
        @Named("Namespace")
        public let namespace: Amazon.SES.MetricsDataSource.Namespace
        @Named("Metrics")
        public var metrics: [Amazon.SES.ExportMetric]
        @Named("StartDate")
        public var startDate: Double
        @Named("EndDate")
        public var endDate: Double

        public init(dimensions: [String: [String]], metrics: [Amazon.SES.ExportMetric], startDate: Double, endDate: Double) {
            self.dimensions = dimensions
            self.metrics = metrics
            self.startDate = startDate
            self.endDate = endDate
            self.namespace = .vdm
        }

        private init(dimensions: [String: [String]], namespace: Amazon.SES.MetricsDataSource.Namespace, metrics: [Amazon.SES.ExportMetric], startDate: Double, endDate: Double) {
            self.dimensions = dimensions
            self.namespace = namespace
            self.metrics = metrics
            self.startDate = startDate
            self.endDate = endDate
        }
    }
}

extension Amazon.SES.MetricsDataSource.Namespace {
    public var description: String { rawValue }
}

extension Amazon.SES.MetricsDataSource {
    public enum Namespace: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vdm = "VDM"
    }
}
