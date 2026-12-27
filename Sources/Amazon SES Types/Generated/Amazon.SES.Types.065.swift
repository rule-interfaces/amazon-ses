import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTenantResourcesResponse: Hashable, Sendable, JSON.Coded {
        @Named("TenantResources")
        public var tenantResources: [Amazon.SES.TenantResource]?
        @Named("NextToken")
        public var nextToken: String?

        public init(tenantResources: [Amazon.SES.TenantResource]? = nil, nextToken: String? = nil) {
            self.tenantResources = tenantResources
            self.nextToken = nextToken
        }
    }
}
