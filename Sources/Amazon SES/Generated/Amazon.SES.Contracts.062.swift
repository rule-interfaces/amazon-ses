public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.DedicatedIps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Warmup: Warmup.Interface, Sendable {
        public protocol Interface {
            func putDedicatedIpWarmupAttributes(ip: String, _ request: AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.Request.PutDedicatedIpWarmupAttributes) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.PutDedicatedIpWarmupAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/dedicated-ips"
        \.ip
        "warmup"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.Request.PutDedicatedIpWarmupAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDedicatedIpWarmupAttributes: Hashable, Sendable, JSON.Coded {
        @Named("WarmupPercentage")
        public var warmupPercentage: Int32

        public init(warmupPercentage: Int32) {
            self.warmupPercentage = warmupPercentage
        }
    }
}
