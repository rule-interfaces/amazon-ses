public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var tenants: AmazonSESContracts.API.V2.Email.Resources.Tenants { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Resources: HTTP.Interface {}
