import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSetupTracking: Hashable, Sendable, JSON.Coded {
        @Named("SubdomainPrefix")
        public var subdomainPrefix: String

        public init(subdomainPrefix: String) {
            self.subdomainPrefix = subdomainPrefix
        }
    }
}
