import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendCustomVerificationEmailResponse: Hashable, Sendable, JSON.Coded {
        @Named("MessageId")
        public var messageId: String?

        public init(messageId: String? = nil) {
            self.messageId = messageId
        }
    }
}
