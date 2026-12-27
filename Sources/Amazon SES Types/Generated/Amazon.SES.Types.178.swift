import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmimeSigningScheme: Hashable, Sendable, JSON.Coded {
        @Named("SignatureFormat")
        public var signatureFormat: String?

        public init(signatureFormat: String? = nil) {
            self.signatureFormat = signatureFormat
        }
    }
}
