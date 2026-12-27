public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Suppression: Suppression.Interface, Sendable {
        public protocol Interface {
            var addresses: AmazonSESContracts.API.V2.Email.Suppression.Addresses { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Suppression: HTTP.Interface {}
