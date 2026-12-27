import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListEmailIdentityCertificatesResponse: Hashable, Sendable, JSON.Coded {
        @Named("Certificates")
        public var certificates: [Amazon.SES.IdentityCertificate]?
        @Named("NextToken")
        public var nextToken: String?

        public init(certificates: [Amazon.SES.IdentityCertificate]? = nil, nextToken: String? = nil) {
            self.certificates = certificates
            self.nextToken = nextToken
        }
    }
}
