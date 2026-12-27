import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTenantsResponse: Hashable, Sendable, JSON.Coded {
        @Named("Tenants")
        public var tenants: [Amazon.SES.TenantInfo]?
        @Named("NextToken")
        public var nextToken: String?

        public init(tenants: [Amazon.SES.TenantInfo]? = nil, nextToken: String? = nil) {
            self.tenants = tenants
            self.nextToken = nextToken
        }
    }
}
