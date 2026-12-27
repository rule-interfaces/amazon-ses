import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeliverabilityTestReportResponse: Hashable, Sendable, JSON.Coded {
        @Named("DeliverabilityTestReport")
        public var deliverabilityTestReport: Amazon.SES.DeliverabilityTestReport
        @Named("OverallPlacement")
        public var overallPlacement: Amazon.SES.PlacementStatistics
        @Named("IspPlacements")
        public var ispPlacements: [Amazon.SES.IspPlacement]
        @Named("Message")
        public var message: String?
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?

        public init(
            deliverabilityTestReport: Amazon.SES.DeliverabilityTestReport,
            overallPlacement: Amazon.SES.PlacementStatistics,
            ispPlacements: [Amazon.SES.IspPlacement],
            message: String? = nil,
            tags: [Amazon.SES.Tag]? = nil
        ) {
            self.deliverabilityTestReport = deliverabilityTestReport
            self.overallPlacement = overallPlacement
            self.ispPlacements = ispPlacements
            self.message = message
            self.tags = tags
        }
    }
}
