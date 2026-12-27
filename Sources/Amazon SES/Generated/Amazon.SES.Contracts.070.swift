public import Amazon_SES_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Insights: Insights.Interface, Sendable {
        public protocol Interface {
            func getMessageInsights(messageId: String) async throws(Amazon.SES.Failure) -> Amazon.SES.GetMessageInsightsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Insights: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Insights.GetMessageInsights: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/insights"
        \.messageId
    }
}
