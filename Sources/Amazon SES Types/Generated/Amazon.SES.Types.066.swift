import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTenantResponse: Hashable, Sendable, JSON.Coded {
        @Named("Tenant")
        public var tenant: Amazon.SES.Tenant?

        public init(tenant: Amazon.SES.Tenant? = nil) {
            self.tenant = tenant
        }
    }
}
