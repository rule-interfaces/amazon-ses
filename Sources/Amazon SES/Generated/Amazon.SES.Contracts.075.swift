public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListConfigurationSets: ListConfigurationSets.Interface, Sendable {
        public protocol Interface {
            func listConfigurationSets(
                _ request: AmazonSESContracts.API.V2.Email.ListConfigurationSets.Request.ListConfigurationSets
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListConfigurationSetsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.ListConfigurationSets: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.ListConfigurationSets.ListConfigurationSets: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/list-configuration-sets"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.ListConfigurationSets.Request.ListConfigurationSets.self)
    }
}

extension AmazonSESContracts.API.V2.Email.ListConfigurationSets {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.ListConfigurationSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConfigurationSets: Hashable, Sendable, JSON.Coded {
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
