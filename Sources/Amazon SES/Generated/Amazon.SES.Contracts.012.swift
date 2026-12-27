public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.ConfigurationSets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ReputationOptions: ReputationOptions.Interface, Sendable {
        public protocol Interface {
            func putConfigurationSetReputationOptions(
                configurationSetName: String,
                _ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.Request.PutConfigurationSetReputationOptions
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.PutConfigurationSetReputationOptions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/configuration-sets"
        \.configurationSetName
        "reputation-options"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.Request.PutConfigurationSetReputationOptions.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutConfigurationSetReputationOptions: Hashable, Sendable, JSON.Coded {
        @Named("ReputationMetricsEnabled")
        public var reputationMetricsEnabled: Bool?

        public init(reputationMetricsEnabled: Bool? = nil) {
            self.reputationMetricsEnabled = reputationMetricsEnabled
        }
    }
}
