import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEmailAddressInsightsResponse: Hashable, Sendable, JSON.Coded {
        @Named("MailboxValidation")
        public var mailboxValidation: Amazon.SES.MailboxValidation?

        public init(mailboxValidation: Amazon.SES.MailboxValidation? = nil) {
            self.mailboxValidation = mailboxValidation
        }
    }
}
