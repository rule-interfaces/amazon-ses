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
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DedicatedIpPools: DedicatedIpPools.Interface, Sendable {
        public protocol Interface {
            var scaling: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling { get }
            func listDedicatedIpPools(
                _ query: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.ListDedicatedIpPoolsQuery
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListDedicatedIpPoolsResponse
            func createDedicatedIpPool(_ request: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool) async throws(Amazon.SES.Failure)
            func getDedicatedIpPool(poolName: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetDedicatedIpPoolResponse
            func deleteDedicatedIpPool(poolName: String) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.ListDedicatedIpPools: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/dedicated-ip-pools"
        HTTP.Query.form(AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.ListDedicatedIpPoolsQuery.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.CreateDedicatedIpPool: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/dedicated-ip-pools"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.GetDedicatedIpPool: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/dedicated-ip-pools"
        \.poolName
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.DeleteDedicatedIpPool: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/email/dedicated-ip-pools"
        \.poolName
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListDedicatedIpPoolsQuery: Hashable, Sendable, Form.Coded {
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(nextToken: String? = nil, pageSize: Int32? = nil) {
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDedicatedIpPool: Hashable, Sendable, JSON.Coded {
        @Named("PoolName")
        public var poolName: String
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]?
        @Named("ScalingMode")
        public var scalingMode: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool.ScalingMode?

        public init(poolName: String, tags: [Amazon.SES.Tag]? = nil, scalingMode: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool.ScalingMode? = nil) {
            self.poolName = poolName
            self.tags = tags
            self.scalingMode = scalingMode
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool.ScalingMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "MANAGED": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .managed: "MANAGED"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool {
    public enum ScalingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case managed
        case other(String)
    }
}
