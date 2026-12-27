import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliverabilityTestReport: Hashable, Sendable, JSON.Coded {
        @Named("ReportId")
        public var reportId: String?
        @Named("ReportName")
        public var reportName: String?
        @Named("Subject")
        public var subject: String?
        @Named("FromEmailAddress")
        public var fromEmailAddress: String?
        @Named("CreateDate")
        public var createDate: Double?
        @Named("DeliverabilityTestStatus")
        public var deliverabilityTestStatus: Amazon.SES.DeliverabilityTestReport.DeliverabilityTestStatus?

        public init(
            reportId: String? = nil,
            reportName: String? = nil,
            subject: String? = nil,
            fromEmailAddress: String? = nil,
            createDate: Double? = nil,
            deliverabilityTestStatus: Amazon.SES.DeliverabilityTestReport.DeliverabilityTestStatus? = nil
        ) {
            self.reportId = reportId
            self.reportName = reportName
            self.subject = subject
            self.fromEmailAddress = fromEmailAddress
            self.createDate = createDate
            self.deliverabilityTestStatus = deliverabilityTestStatus
        }
    }
}

extension Amazon.SES.DeliverabilityTestReport.DeliverabilityTestStatus {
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

extension Amazon.SES.DeliverabilityTestReport {
    public enum DeliverabilityTestStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}
