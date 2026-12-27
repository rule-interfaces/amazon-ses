import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressedDestinationAttributes: Hashable, Sendable, JSON.Coded {
        @Named("MessageId")
        public var messageId: String?
        @Named("FeedbackId")
        public var feedbackId: String?

        public init(messageId: String? = nil, feedbackId: String? = nil) {
            self.messageId = messageId
            self.feedbackId = feedbackId
        }
    }
}
