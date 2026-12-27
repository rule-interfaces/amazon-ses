public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Identities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Dkim: Dkim.Interface, Sendable {
        public protocol Interface {
            var signing: AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing { get }
            func putEmailIdentityDkimAttributes(
                emailIdentity: String,
                _ request: AmazonSESContracts.API.V2.Email.Identities.Dkim.Request.PutEmailIdentityDkimAttributes
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Dkim: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Identities.Dkim.PutEmailIdentityDkimAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/identities"
        \.emailIdentity
        "dkim"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identities.Dkim.Request.PutEmailIdentityDkimAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Dkim {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Identities.Dkim.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutEmailIdentityDkimAttributes: Hashable, Sendable, JSON.Coded {
        @Named("SigningEnabled")
        public var signingEnabled: Bool?

        public init(signingEnabled: Bool? = nil) {
            self.signingEnabled = signingEnabled
        }
    }
}
