import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDeliverabilityTestReportResponse: Hashable, Sendable, JSON.Coded {
        @Named("ReportId")
        public var reportId: String
        @Named("DeliverabilityTestStatus")
        public var deliverabilityTestStatus: Amazon.SES.CreateDeliverabilityTestReportResponse.DeliverabilityTestStatus

        public init(reportId: String, deliverabilityTestStatus: Amazon.SES.CreateDeliverabilityTestReportResponse.DeliverabilityTestStatus) {
            self.reportId = reportId
            self.deliverabilityTestStatus = deliverabilityTestStatus
        }
    }
}

extension Amazon.SES.CreateDeliverabilityTestReportResponse.DeliverabilityTestStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "IN_PROGRESS": .inProgress
            case "COMPLETED": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "IN_PROGRESS"
        case .completed: "COMPLETED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.CreateDeliverabilityTestReportResponse {
    public enum DeliverabilityTestStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}
