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
    public struct Vdm: Vdm.Interface, Sendable {
        public protocol Interface {
            func putAccountVdmAttributes(_ request: AmazonSESContracts.API.V2.Email.Account.Vdm.Request.PutAccountVdmAttributes) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Vdm: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Account.Vdm.PutAccountVdmAttributes: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/account/vdm"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Account.Vdm.Request.PutAccountVdmAttributes.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Account.Vdm {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Account.Vdm.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PutAccountVdmAttributes: Hashable, Sendable, JSON.Coded {
        @Named("VdmAttributes")
        public var vdmAttributes: Amazon.SES.VdmAttributes

        public init(vdmAttributes: Amazon.SES.VdmAttributes) {
            self.vdmAttributes = vdmAttributes
        }
    }
}
