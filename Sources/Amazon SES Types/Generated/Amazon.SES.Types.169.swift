import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTenantMetadata: Hashable, Sendable, JSON.Coded {
        @Named("TenantName")
        public var tenantName: String?
        @Named("TenantId")
        public var tenantId: String?
        @Named("ResourceArn")
        public var resourceArn: String?
        @Named("AssociatedTimestamp")
        public var associatedTimestamp: Double?

        public init(tenantName: String? = nil, tenantId: String? = nil, resourceArn: String? = nil, associatedTimestamp: Double? = nil) {
            self.tenantName = tenantName
            self.tenantId = tenantId
            self.resourceArn = resourceArn
            self.associatedTimestamp = associatedTimestamp
        }
    }
}
