import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSetupBimi: Hashable, Sendable, JSON.Coded {
        @Named("LogoUrl")
        public var logoUrl: String
        @Named("CertificateUrl")
        public var certificateUrl: String?

        public init(logoUrl: String, certificateUrl: String? = nil) {
            self.logoUrl = logoUrl
            self.certificateUrl = certificateUrl
        }
    }
}
