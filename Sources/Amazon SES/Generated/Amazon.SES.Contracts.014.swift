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
    public struct SuppressionOptions: SuppressionOptions.Interface, Sendable {
        public protocol Interface {
            func putConfigurationSetSuppressionOptions(
                configurationSetName: String,
                _ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.PutConfigurationSetSuppressionOptions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/configuration-sets"
        \.configurationSetName
        "suppression-options"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutConfigurationSetSuppressionOptions: Hashable, Sendable, JSON.Coded {
        @Named("SuppressionScope")
        public var suppressionScope: AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressionScope?
        @Named("SuppressedReasons")
        public var suppressedReasons: [AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressedReasons]?
        @Named("ValidationOptions")
        public var validationOptions: Amazon.SES.SuppressionValidationOptions?

        public init(
            suppressionScope: AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressionScope? = nil,
            suppressedReasons: [AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressedReasons]? = nil,
            validationOptions: Amazon.SES.SuppressionValidationOptions? = nil
        ) {
            self.suppressionScope = suppressionScope
            self.suppressedReasons = suppressedReasons
            self.validationOptions = validationOptions
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressionScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCOUNT": .account
            case "TENANT": .tenant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .account: "ACCOUNT"
        case .tenant: "TENANT"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressedReasons {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BOUNCE": .bounce
            case "COMPLAINT": .complaint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bounce: "BOUNCE"
        case .complaint: "COMPLAINT"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions {
    public enum SuppressionScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case account
        case tenant
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions {
    public enum SuppressedReasons: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bounce
        case complaint
        case other(String)
    }
}
