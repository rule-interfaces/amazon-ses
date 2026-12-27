public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email.Account {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DedicatedIps: DedicatedIps.Interface, Sendable {
        public protocol Interface {
            var warmup: AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Account.DedicatedIps: HTTP.Interface {}
