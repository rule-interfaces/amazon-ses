public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            var batch: AmazonSESContracts.API.V2.Email.Metrics.Batch { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Metrics: HTTP.Interface {}
