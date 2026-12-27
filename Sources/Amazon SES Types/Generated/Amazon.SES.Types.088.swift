import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResourceTenantsResponse: Hashable, Sendable, JSON.Coded {
        @Named("ResourceTenants")
        public var resourceTenants: [Amazon.SES.ResourceTenantMetadata]?
        @Named("NextToken")
        public var nextToken: String?

        public init(resourceTenants: [Amazon.SES.ResourceTenantMetadata]? = nil, nextToken: String? = nil) {
            self.resourceTenants = resourceTenants
            self.nextToken = nextToken
        }
    }
}
