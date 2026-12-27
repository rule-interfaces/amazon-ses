public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sending: Sending.Interface, Sendable {
        public protocol Interface {
            func putAccountSendingAttributes(_ request: AmazonSESContracts.API.V2.Email.Account.Sending.Request.PutAccountSendingAttributes) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Sending: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Account.Sending.PutAccountSendingAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/account/sending"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Account.Sending.Request.PutAccountSendingAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Sending {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Account.Sending.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAccountSendingAttributes: Hashable, Sendable, JSON.Coded {
        @Named("SendingEnabled")
        public var sendingEnabled: Bool?

        public init(sendingEnabled: Bool? = nil) {
            self.sendingEnabled = sendingEnabled
        }
    }
}
