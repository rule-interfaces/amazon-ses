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
    public struct TrackingOptions: TrackingOptions.Interface, Sendable {
        public protocol Interface {
            func putConfigurationSetTrackingOptions(
                configurationSetName: String,
                _ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.PutConfigurationSetTrackingOptions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/configuration-sets"
        \.configurationSetName
        "tracking-options"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutConfigurationSetTrackingOptions: Hashable, Sendable, JSON.Coded {
        @Named("CustomRedirectDomain")
        public var customRedirectDomain: String?
        @Named("HttpsPolicy")
        public var httpsPolicy: AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions.HttpsPolicy?

        public init(customRedirectDomain: String? = nil, httpsPolicy: AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions.HttpsPolicy? = nil) {
            self.customRedirectDomain = customRedirectDomain
            self.httpsPolicy = httpsPolicy
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions.HttpsPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUIRE": .require
            case "REQUIRE_OPEN_ONLY": .requireOpenOnly
            case "OPTIONAL": .optional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .require: "REQUIRE"
        case .requireOpenOnly: "REQUIRE_OPEN_ONLY"
        case .optional: "OPTIONAL"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions {
    public enum HttpsPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case require
        case requireOpenOnly
        case optional
        case other(String)
    }
}
