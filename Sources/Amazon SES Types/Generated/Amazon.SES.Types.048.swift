import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDnsSetupUrlResponse: Hashable, Sendable, JSON.Coded {
        @Named("SetupRecords")
        public var setupRecords: Amazon.SES.DnsSetupRecords
        @Named("SetupUrl")
        public var setupUrl: String?
        @Named("DnsProvider")
        public var dnsProvider: String?

        public init(setupRecords: Amazon.SES.DnsSetupRecords, setupUrl: String? = nil, dnsProvider: String? = nil) {
            self.setupRecords = setupRecords
            self.setupUrl = setupUrl
            self.dnsProvider = dnsProvider
        }
    }
}

extension Amazon.SES.CreateDnsSetupUrlResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "setupRecords": setupRecords as Any,
                "setupUrl": setupUrl.map { _ in "hidden" } as Any,
                "dnsProvider": dnsProvider as Any,
            ],
            displayStyle: .struct
        )
    }
}
