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
    public struct Pool: Pool.Interface, Sendable {
        public protocol Interface {
            func putDedicatedIpInPool(ip: String, _ request: AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.Request.PutDedicatedIpInPool) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.Pool: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.PutDedicatedIpInPool: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/dedicated-ips"
        \.ip
        "pool"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.Request.PutDedicatedIpInPool.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.Pool {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDedicatedIpInPool: Hashable, Sendable, JSON.Coded {
        @Named("DestinationPoolName")
        public var destinationPoolName: String

        public init(destinationPoolName: String) {
            self.destinationPoolName = destinationPoolName
        }
    }
}
