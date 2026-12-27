import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageSecurityOptions: Hashable, Sendable, JSON.Coded {
        @Named("SigningScheme")
        public var signingScheme: Amazon.SES.SigningScheme?

        public init(signingScheme: Amazon.SES.SigningScheme? = nil) {
            self.signingScheme = signingScheme
        }
    }
}
