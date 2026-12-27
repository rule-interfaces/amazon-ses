public import Amazon_SES_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension AmazonSESContracts.API.V2.Email.Vdm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            func getHealth() async throws(Amazon.SES.Failure) -> Amazon.SES.GetHealthResponse
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Health: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Vdm.Health.GetHealth: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/email/vdm/health"
    }
}
