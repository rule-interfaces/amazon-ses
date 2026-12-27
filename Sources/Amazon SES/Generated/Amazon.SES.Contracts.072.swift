public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Reputation.Entities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policy: Policy.Interface, Sendable {
        public protocol Interface {
            func updateReputationEntityPolicy(
                reputationEntityType: String,
                reputationEntityReference: String,
                _ request: AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.Request.UpdateReputationEntityPolicy
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.UpdateReputationEntityPolicy: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/reputation/entities"
        \.reputationEntityType
        \.reputationEntityReference
        "policy"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.Request.UpdateReputationEntityPolicy.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateReputationEntityPolicy: Hashable, Sendable, JSON.Coded {
        @Named("ReputationEntityPolicy")
        public var reputationEntityPolicy: String

        public init(reputationEntityPolicy: String) {
            self.reputationEntityPolicy = reputationEntityPolicy
        }
    }
}
