import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventDetails: Hashable, Sendable, JSON.Coded {
        @Named("Bounce")
        public var bounce: Amazon.SES.Bounce?
        @Named("Complaint")
        public var complaint: Amazon.SES.Complaint?

        public init(bounce: Amazon.SES.Bounce? = nil, complaint: Amazon.SES.Complaint? = nil) {
            self.bounce = bounce
            self.complaint = complaint
        }
    }
}
