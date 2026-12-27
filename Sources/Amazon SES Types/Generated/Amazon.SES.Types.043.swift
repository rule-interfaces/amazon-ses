import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEmailIdentityPoliciesResponse: Hashable, Sendable, JSON.Coded {
        @Named("Policies")
        public var policies: [String: String]?

        public init(policies: [String: String]? = nil) {
            self.policies = policies
        }
    }
}
