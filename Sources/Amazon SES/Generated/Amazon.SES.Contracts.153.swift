public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Vdm.Recommendation.Events {
    public struct List: Sendable {
        package let contract: AmazonSESContracts.API
        package let recommendationId: String
    }
}

extension Amazon.SES.Path.V2.Email.Vdm.Recommendation.Events {
    public var list: Amazon.SES.Path.V2.Email.Vdm.Recommendation.Events.List { .init(contract: contract, recommendationId: recommendationId) }
}

extension Amazon.SES.Path.V2.Email.Vdm.Recommendation.Events.List {
    public func listRecommendationEvents(
        type: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.TypeValue? = nil,
        sortOrder: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.SortOrder? = nil,
        nextToken: String? = nil,
        pageSize: Int32? = nil
    ) async throws(Amazon.SES.Failure) -> Amazon.SES.ListRecommendationEventsResponse {
        try await self.contract.v2.email.vdm.recommendations.events.list.listRecommendationEvents(
            recommendationId: self.recommendationId,
            AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents(type: type, sortOrder: sortOrder, nextToken: nextToken, pageSize: pageSize)
        )
    }
}
