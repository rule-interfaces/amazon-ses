public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vdm: Vdm.Interface, Sendable {
        public protocol Interface {
            var health: AmazonSESContracts.API.V2.Email.Vdm.Health { get }
            var recommendations: AmazonSESContracts.API.V2.Email.Vdm.Recommendations { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Vdm: HTTP.Interface {}
