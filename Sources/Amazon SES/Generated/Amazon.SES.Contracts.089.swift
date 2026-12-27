public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var email: AmazonSESContracts.API.V2.Email { get }
        }
    }
}

extension AmazonSESContracts.API.V2: HTTP.Interface {}
