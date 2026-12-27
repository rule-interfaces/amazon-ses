import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        @Named("Subject")
        public var subject: Amazon.SES.Content
        @Named("Body")
        public var body: Amazon.SES.Body
        @Named("Headers")
        public var headers: [Amazon.SES.MessageHeader]?
        @Named("Attachments")
        public var attachments: [Amazon.SES.Attachment]?

        public init(subject: Amazon.SES.Content, body: Amazon.SES.Body, headers: [Amazon.SES.MessageHeader]? = nil, attachments: [Amazon.SES.Attachment]? = nil) {
            self.subject = subject
            self.body = body
            self.headers = headers
            self.attachments = attachments
        }
    }
}
