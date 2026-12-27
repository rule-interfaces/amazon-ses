public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Vdm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recommendations: Recommendations.Interface, Sendable {
        public protocol Interface {
            var events: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events { get }
            func getRecommendation(recommendationId: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetRecommendationResponse
            func updateRecommendation(recommendationId: String, _ request: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation) async throws(Amazon.SES.Failure)
            func listRecommendations(
                _ request: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.ListRecommendations
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListRecommendationsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.GetRecommendation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/vdm/recommendations"
        \.recommendationId
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.UpdateRecommendation: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/vdm/recommendations"
        \.recommendationId
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.ListRecommendations: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/vdm/recommendations"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.ListRecommendations.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRecommendation: Hashable, Sendable, JSON.Coded {
        @Named("Status")
        public var status: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation.Status?

        public init(status: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation.Status? = nil) {
            self.status = status
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRecommendations: Hashable, Sendable, JSON.Coded {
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

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACCEPTED": .accepted
            case "REJECTED": .rejected
            case "REVERTED": .reverted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accepted: "ACCEPTED"
        case .rejected: "REJECTED"
        case .reverted: "REVERTED"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accepted
        case rejected
        case reverted
        case other(String)
    }
}
