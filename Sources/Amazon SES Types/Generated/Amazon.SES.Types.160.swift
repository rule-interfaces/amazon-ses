import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MailboxValidation: Hashable, Sendable, JSON.Coded {
        @Named("IsValid")
        public var isValid: Amazon.SES.EmailAddressInsightsVerdict?
        @Named("Evaluations")
        public var evaluations: Amazon.SES.EmailAddressInsightsMailboxEvaluations?

        public init(isValid: Amazon.SES.EmailAddressInsightsVerdict? = nil, evaluations: Amazon.SES.EmailAddressInsightsMailboxEvaluations? = nil) {
            self.isValid = isValid
            self.evaluations = evaluations
        }
    }
}
