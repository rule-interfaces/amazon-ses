public import Amazon_SES_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DedicatedIps: DedicatedIps.Interface, Sendable {
        public protocol Interface {
            var pool: AmazonSESContracts.API.V2.Email.DedicatedIps.Pool { get }
            var warmup: AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup { get }
            func getDedicatedIp(ip: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetDedicatedIpResponse
            func getDedicatedIps(_ query: AmazonSESContracts.API.V2.Email.DedicatedIps.Request.GetDedicatedIpsQuery) async throws(Amazon.SES.Failure) -> Amazon.SES.GetDedicatedIpsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.GetDedicatedIp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/dedicated-ips"
        \.ip
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.GetDedicatedIps: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/dedicated-ips"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.DedicatedIps.Request.GetDedicatedIpsQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DedicatedIps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetDedicatedIpsQuery: Hashable, Sendable, Form.Coded {
        @Named("PoolName")
        public var poolName: String?
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(poolName: String? = nil, nextToken: String? = nil, pageSize: Int32? = nil) {
            self.poolName = poolName
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}
