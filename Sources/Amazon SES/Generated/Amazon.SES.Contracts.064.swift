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
    public struct EmailAddressInsights: EmailAddressInsights.Interface, Sendable {
        public protocol Interface {
            func getEmailAddressInsights(
                _ request: AmazonSESContracts.API.V2.Email.EmailAddressInsights.Request.GetEmailAddressInsights
            ) async throws(Amazon.SES.Failure) -> Amazon.SES.GetEmailAddressInsightsResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.EmailAddressInsights: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.EmailAddressInsights.GetEmailAddressInsights: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/email/email-address-insights"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.EmailAddressInsights.Request.GetEmailAddressInsights.self)
    }
}

extension AmazonSESContracts.API.V2.Email.EmailAddressInsights {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.EmailAddressInsights.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetEmailAddressInsights: Hashable, Sendable, JSON.Coded {
        @Named("EmailAddress")
        public var emailAddress: String

        public init(emailAddress: String) {
            self.emailAddress = emailAddress
        }
    }
}
