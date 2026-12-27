import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Complaint: Hashable, Sendable, JSON.Coded {
        @Named("ComplaintSubType")
        public var complaintSubType: String?
        @Named("ComplaintFeedbackType")
        public var complaintFeedbackType: String?

        public init(complaintSubType: String? = nil, complaintFeedbackType: String? = nil) {
            self.complaintSubType = complaintSubType
            self.complaintFeedbackType = complaintFeedbackType
        }
    }
}
