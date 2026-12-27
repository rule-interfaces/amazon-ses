public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email.Vdm.Recommendation {
    public struct Events: Sendable {
        package let contract: AmazonSESContracts.API
        package let recommendationId: String
    }
}

extension Amazon.SES.Path.V2.Email.Vdm.Recommendation {
    public var events: Amazon.SES.Path.V2.Email.Vdm.Recommendation.Events { .init(contract: contract, recommendationId: recommendationId) }
}
