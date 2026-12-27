public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Vdm {
    public struct Recommendations: Sendable {
        package let contract: AmazonSESContracts.API
    }
}

extension Amazon.SES.Path.V2.Email.Vdm {
    public var recommendations: Amazon.SES.Path.V2.Email.Vdm.Recommendations { .init(contract: contract) }
}

extension Amazon.SES.Path.V2.Email.Vdm.Recommendations {
    public func listRecommendations(filter: [String: String]? = nil, nextToken: String? = nil, pageSize: Int32? = nil) async throws(Amazon.SES.Failure) -> Amazon.SES.ListRecommendationsResponse {
        try await self.contract.v2.email.vdm.recommendations.listRecommendations(
            AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.ListRecommendations(filter: filter, nextToken: nextToken, pageSize: pageSize)
        )
    }
}
