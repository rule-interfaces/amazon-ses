public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            func listRecommendationEvents(
                recommendationId: String,
                _ request: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListRecommendationEventsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.ListRecommendationEvents: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/vdm/recommendations"
        \.recommendationId
        "events/list"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRecommendationEvents: Hashable, Sendable, JSON.Coded {
        @Named("Type")
        public var type: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.TypeValue?
        @Named("SortOrder")
        public var sortOrder: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.SortOrder?
        @Named("NextToken")
        public var nextToken: String?
        @Named("PageSize")
        public var pageSize: Int32?

        public init(
            type: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.TypeValue? = nil,
            sortOrder: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.SortOrder? = nil,
            nextToken: String? = nil,
            pageSize: Int32? = nil
        ) {
            self.type = type
            self.sortOrder = sortOrder
            self.nextToken = nextToken
            self.pageSize = pageSize
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVIDENCE": .evidence
            case "ACTION": .action
            case "OUTCOME": .outcome
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .evidence: "EVIDENCE"
        case .action: "ACTION"
        case .outcome: "OUTCOME"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.SortOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASCENDING": .ascending
            case "DESCENDING": .descending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ascending: "ASCENDING"
        case .descending: "DESCENDING"
        case .other(let value): value
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evidence
        case action
        case outcome
        case other(String)
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents {
    public enum SortOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ascending
        case descending
        case other(String)
    }
}
