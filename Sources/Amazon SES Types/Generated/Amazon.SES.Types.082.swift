import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetMessageInsightsResponse: Hashable, Sendable, JSON.Coded {
        @Named("MessageId")
        public var messageId: String?
        @Named("FromEmailAddress")
        public var fromEmailAddress: String?
        @Named("Subject")
        public var subject: String?
        @Named("EmailTags")
        public var emailTags: [Amazon.SES.MessageTag]?
        @Named("Insights")
        public var insights: [Amazon.SES.EmailInsights]?

        public init(messageId: String? = nil, fromEmailAddress: String? = nil, subject: String? = nil, emailTags: [Amazon.SES.MessageTag]? = nil, insights: [Amazon.SES.EmailInsights]? = nil) {
            self.messageId = messageId
            self.fromEmailAddress = fromEmailAddress
            self.subject = subject
            self.emailTags = emailTags
            self.insights = insights
        }
    }
}

extension Amazon.SES.GetMessageInsightsResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "messageId": messageId as Any,
                "fromEmailAddress": fromEmailAddress.map { _ in "hidden" } as Any,
                "subject": subject.map { _ in "hidden" } as Any,
                "emailTags": emailTags as Any,
                "insights": insights as Any,
            ],
            displayStyle: .struct
        )
    }
}
