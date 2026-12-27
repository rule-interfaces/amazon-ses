public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Reputation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entities: Entities.Interface, Sendable {
        public protocol Interface {
            var customerManagedStatus: AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus { get }
            var policy: AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy { get }
            func getReputationEntity(reputationEntityType: String, reputationEntityReference: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetReputationEntityResponse
            func listReputationEntities(
                _ request: AmazonSESContracts.API.V2.Email.Reputation.Entities.Request.ListReputationEntities
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListReputationEntitiesResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.GetReputationEntity: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/reputation/entities"
        \.reputationEntityType
        \.reputationEntityReference
    }
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.ListReputationEntities: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/reputation/entities"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Reputation.Entities.Request.ListReputationEntities.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListReputationEntities: Hashable, Sendable, JSON.Coded {
        @Named("Filter")
        public var filter: [String: String]?
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(filter: [String: String]? = nil, nextToken: String? = nil, pageSize: Int32? = nil) {
            self.filter = filter
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}
