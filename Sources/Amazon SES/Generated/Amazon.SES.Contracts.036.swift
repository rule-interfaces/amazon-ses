public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Identities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func putEmailIdentityFeedbackAttributes(
                emailIdentity: String,
                _ request: AmazonSESContracts.API.V2.Email.Identities.Feedback.Request.PutEmailIdentityFeedbackAttributes
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Feedback: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Identities.Feedback.PutEmailIdentityFeedbackAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/identities"
        \.emailIdentity
        "feedback"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Identities.Feedback.Request.PutEmailIdentityFeedbackAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Identities.Feedback {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Identities.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutEmailIdentityFeedbackAttributes: Hashable, Sendable, JSON.Coded {
        @Named("EmailForwardingEnabled")
        public var emailForwardingEnabled: Bool?

        public init(emailForwardingEnabled: Bool? = nil) {
            self.emailForwardingEnabled = emailForwardingEnabled
        }
    }
}
