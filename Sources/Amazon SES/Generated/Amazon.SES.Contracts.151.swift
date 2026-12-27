public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Vdm {
    public struct Recommendation: Sendable {
        package let contract: AmazonSESContracts.API
        package let recommendationId: String
    }
}

extension Amazon.SES.Path.V2.Email.Vdm {
    public func recommendation(_ recommendationId: String) -> Amazon.SES.Path.V2.Email.Vdm.Recommendation { .init(contract: contract, recommendationId: recommendationId) }
}

extension Amazon.SES.Path.V2.Email.Vdm.Recommendation {
    public func getRecommendation() async throws(Amazon.SES.Failure) -> Amazon.SES.GetRecommendationResponse {
        try await self.contract.v2.email.vdm.recommendations.getRecommendation(recommendationId: self.recommendationId)
    }

    public func updateRecommendation(status: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation.Status? = nil) async throws(Amazon.SES.Failure) {
        try await self.contract.v2.email.vdm.recommendations.updateRecommendation(
            recommendationId: self.recommendationId,
            AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation(status: status)
        )
    }
}
