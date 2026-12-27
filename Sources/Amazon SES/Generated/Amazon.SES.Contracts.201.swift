public import Amazon_SES_Types

extension Amazon.SES.Path.V2.Email {
    public struct Message: Sendable {
        package let contract: AmazonSESContracts.API
        package let messageId: String
    }
}

extension Amazon.SES.Path.V2.Email {
    public func message(_ messageId: String) -> Amazon.SES.Path.V2.Email.Message { .init(contract: contract, messageId: messageId) }
}

extension Amazon.SES.Path.V2.Email.Message {
    public func getMessageInsights() async throws(Amazon.SES.Failure) -> Amazon.SES.GetMessageInsightsResponse {
        try await self.contract.v2.email.insights.getMessageInsights(messageId: self.messageId)
    }
}
