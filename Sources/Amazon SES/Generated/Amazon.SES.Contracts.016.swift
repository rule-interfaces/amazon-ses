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
    public struct VdmOptions: VdmOptions.Interface, Sendable {
        public protocol Interface {
            func putConfigurationSetVdmOptions(
                configurationSetName: String,
                _ request: AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.Request.PutConfigurationSetVdmOptions
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.PutConfigurationSetVdmOptions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/configuration-sets"
        \.configurationSetName
        "vdm-options"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.Request.PutConfigurationSetVdmOptions.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutConfigurationSetVdmOptions: Hashable, Sendable, JSON.Coded {
        @Named("VdmOptions")
        public var vdmOptions: Amazon.SES.VdmOptions?

        public init(vdmOptions: Amazon.SES.VdmOptions? = nil) {
            self.vdmOptions = vdmOptions
        }
    }
}
