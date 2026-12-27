public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reputation: Reputation.Interface, Sendable {
        public protocol Interface {
            var entities: AmazonSESContracts.API.V2.Email.Reputation.Entities { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Reputation: HTTP.Interface {}
