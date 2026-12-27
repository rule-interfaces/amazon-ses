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
    public struct ArchivingOptions: ArchivingOptions.Interface, Sendable {
        public protocol Interface {
            func putConfigurationSetArchivingOptions(
                configurationSetName: String,
                _ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.Request.PutConfigurationSetArchivingOptions
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.PutConfigurationSetArchivingOptions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/configuration-sets"
        \.configurationSetName
        "archiving-options"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.Request.PutConfigurationSetArchivingOptions.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutConfigurationSetArchivingOptions: Hashable, Sendable, JSON.Coded {
        @Named("ArchiveArn")
        public var archiveArn: String?

        public init(archiveArn: String? = nil) {
            self.archiveArn = archiveArn
        }
    }
}
