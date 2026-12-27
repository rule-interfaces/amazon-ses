public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scaling: Scaling.Interface, Sendable {
        public protocol Interface {
            func putDedicatedIpPoolScalingAttributes(
                poolName: String,
                _ request: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.PutDedicatedIpPoolScalingAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/dedicated-ip-pools"
        \.poolName
        "scaling"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutDedicatedIpPoolScalingAttributes: Hashable, Sendable, JSON.Coded {
        @Named("ScalingMode")
        public var scalingMode: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes.ScalingMode

        public init(scalingMode: AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes.ScalingMode) {
            self.scalingMode = scalingMode
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes.ScalingMode {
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

extension AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes {
    public enum ScalingMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case managed
        case other(String)
    }
}
