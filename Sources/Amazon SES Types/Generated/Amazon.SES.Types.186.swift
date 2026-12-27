import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SOARecord: Hashable, Sendable, JSON.Coded {
        @Named("PrimaryNameServer")
        public var primaryNameServer: String?
        @Named("AdminEmail")
        public var adminEmail: String?
        @Named("SerialNumber")
        public var serialNumber: Int64?

        public init(primaryNameServer: String? = nil, adminEmail: String? = nil, serialNumber: Int64? = nil) {
            self.primaryNameServer = primaryNameServer
            self.adminEmail = adminEmail
            self.serialNumber = serialNumber
        }
    }
}
