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
    public struct DeliveryOptions: DeliveryOptions.Interface, Sendable {
        public protocol Interface {
            func putConfigurationSetDeliveryOptions(
                configurationSetName: String,
                _ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.PutConfigurationSetDeliveryOptions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/configuration-sets"
        \.configurationSetName
        "delivery-options"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutConfigurationSetDeliveryOptions: Hashable, Sendable, JSON.Coded {
        @Named("TlsPolicy")
        public var tlsPolicy: AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.TlsPolicy?
        @Named("SendingPoolName")
        public var sendingPoolName: String?
        @Named("MaxDeliverySeconds")
        public var maxDeliverySeconds: Int64?
        @Named("SharedPoolDeliveryMode")
        public var sharedPoolDeliveryMode: AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.SharedPoolDeliveryMode?

        public init(
            tlsPolicy: AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.TlsPolicy? = nil,
            sendingPoolName: String? = nil,
            maxDeliverySeconds: Int64? = nil,
            sharedPoolDeliveryMode: AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.SharedPoolDeliveryMode? = nil
        ) {
            self.tlsPolicy = tlsPolicy
            self.sendingPoolName = sendingPoolName
            self.maxDeliverySeconds = maxDeliverySeconds
            self.sharedPoolDeliveryMode = sharedPoolDeliveryMode
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.TlsPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REQUIRE": .require
            case "OPTIONAL": .optional
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .require: "REQUIRE"
        case .optional: "OPTIONAL"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.SharedPoolDeliveryMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "REGIONAL": .regional
            case "ACCOUNT": .account
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .regional: "REGIONAL"
        case .account: "ACCOUNT"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions {
    public enum TlsPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case require
        case optional
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions {
    public enum SharedPoolDeliveryMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case regional
        case account
        case other(String)
    }
}
