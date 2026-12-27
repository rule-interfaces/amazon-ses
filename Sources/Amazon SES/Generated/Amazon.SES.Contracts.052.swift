public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Account.DedicatedIps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Warmup: Warmup.Interface, Sendable {
        public protocol Interface {
            func putAccountDedicatedIpWarmupAttributes(
                _ request: AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.Request.PutAccountDedicatedIpWarmupAttributes
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.PutAccountDedicatedIpWarmupAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/account/dedicated-ips/warmup"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.Request.PutAccountDedicatedIpWarmupAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAccountDedicatedIpWarmupAttributes: Hashable, Sendable, JSON.Coded {
        @Named("AutoWarmupEnabled")
        public var autoWarmupEnabled: Bool?

        public init(autoWarmupEnabled: Bool? = nil) {
            self.autoWarmupEnabled = autoWarmupEnabled
        }
    }
}
