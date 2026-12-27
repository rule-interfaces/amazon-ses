public import Amazon_SES_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            var dedicatedIps: AmazonSESContracts.API.V2.Email.Account.DedicatedIps { get }
            var delivery: AmazonSESContracts.API.V2.Email.Account.Delivery { get }
            var details: AmazonSESContracts.API.V2.Email.Account.Details { get }
            var pricingAttributes: AmazonSESContracts.API.V2.Email.Account.PricingAttributes { get }
            var sending: AmazonSESContracts.API.V2.Email.Account.Sending { get }
            var suppression: AmazonSESContracts.API.V2.Email.Account.Suppression { get }
            var vdm: AmazonSESContracts.API.V2.Email.Account.Vdm { get }
            func getAccount() async throws(Amazon.SES.Failure) -> Amazon.SES.GetAccountResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Account.GetAccount: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/account"
    }
}
