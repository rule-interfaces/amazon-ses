public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var list: AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events: HTTP.Interface {}
