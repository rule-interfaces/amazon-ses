public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identity: Identity.Interface, Sendable {
        public protocol Interface {
            var certificates: AmazonSESContracts.API.V2.Email.Identity.Certificates { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Identity: HTTP.Interface {}
