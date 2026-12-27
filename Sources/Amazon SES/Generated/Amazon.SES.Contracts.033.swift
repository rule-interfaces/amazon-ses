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
    public struct ConfigurationSet: ConfigurationSet.Interface, Sendable {
        public protocol Interface {
            func putEmailIdentityConfigurationSetAttributes(
                emailIdentity: String,
                _ request: AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.Request.PutEmailIdentityConfigurationSetAttributes
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.PutEmailIdentityConfigurationSetAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/identities"
        \.emailIdentity
        "configuration-set"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.Request.PutEmailIdentityConfigurationSetAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutEmailIdentityConfigurationSetAttributes: Hashable, Sendable, JSON.Coded {
        @Named("ConfigurationSetName")
        public var configurationSetName: String?

        public init(configurationSetName: String? = nil) {
            self.configurationSetName = configurationSetName
        }
    }
}
