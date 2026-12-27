public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var v2: AmazonSESContracts.API.V2 { get }
        }
    }
}

extension AmazonSESContracts.API: HTTP.Interface {}
