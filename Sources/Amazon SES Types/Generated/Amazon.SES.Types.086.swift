import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEmailIdentitiesResponse: Hashable, Sendable, JSON.Coded {
        @Named("EmailIdentities")
        public var emailIdentities: [Amazon.SES.IdentityInfo]?
        @Named("NextToken")
        public var nextToken: String?

        public init(emailIdentities: [Amazon.SES.IdentityInfo]? = nil, nextToken: String? = nil) {
            self.emailIdentities = emailIdentities
            self.nextToken = nextToken
        }
    }
}
