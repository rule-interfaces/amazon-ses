import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAddressInsightsMailboxEvaluations: Hashable, Sendable, JSON.Coded {
        @Named("HasValidSyntax")
        public var hasValidSyntax: Amazon.SES.EmailAddressInsightsVerdict?
        @Named("HasValidDnsRecords")
        public var hasValidDnsRecords: Amazon.SES.EmailAddressInsightsVerdict?
        @Named("MailboxExists")
        public var mailboxExists: Amazon.SES.EmailAddressInsightsVerdict?
        @Named("IsRoleAddress")
        public var isRoleAddress: Amazon.SES.EmailAddressInsightsVerdict?
        @Named("IsDisposable")
        public var isDisposable: Amazon.SES.EmailAddressInsightsVerdict?
        @Named("IsRandomInput")
        public var isRandomInput: Amazon.SES.EmailAddressInsightsVerdict?

        public init(
            hasValidSyntax: Amazon.SES.EmailAddressInsightsVerdict? = nil,
            hasValidDnsRecords: Amazon.SES.EmailAddressInsightsVerdict? = nil,
            mailboxExists: Amazon.SES.EmailAddressInsightsVerdict? = nil,
            isRoleAddress: Amazon.SES.EmailAddressInsightsVerdict? = nil,
            isDisposable: Amazon.SES.EmailAddressInsightsVerdict? = nil,
            isRandomInput: Amazon.SES.EmailAddressInsightsVerdict? = nil
        ) {
            self.hasValidSyntax = hasValidSyntax
            self.hasValidDnsRecords = hasValidDnsRecords
            self.mailboxExists = mailboxExists
            self.isRoleAddress = isRoleAddress
            self.isDisposable = isDisposable
            self.isRandomInput = isRandomInput
        }
    }
}
