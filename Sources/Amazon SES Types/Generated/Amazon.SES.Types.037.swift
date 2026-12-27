import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDeliverabilityTestReportsResponse: Hashable, Sendable, JSON.Coded {
        @Named("DeliverabilityTestReports")
        public var deliverabilityTestReports: [Amazon.SES.DeliverabilityTestReport]
        @Named("NextToken")
        public var nextToken: String?

        public init(deliverabilityTestReports: [Amazon.SES.DeliverabilityTestReport], nextToken: String? = nil) {
            self.deliverabilityTestReports = deliverabilityTestReports
            self.nextToken = nextToken
        }
    }
}
