public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenant: Tenant.Interface, Sendable {
        public protocol Interface {
            var suppression: AmazonSESContracts.API.V2.Email.Tenant.Suppression { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Tenant: HTTP.Interface {}
