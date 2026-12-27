public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenants: Tenants.Interface, Sendable {
        public protocol Interface {
            var list: AmazonSESContracts.API.V2.Email.Resources.Tenants.List { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Resources.Tenants: HTTP.Interface {}
