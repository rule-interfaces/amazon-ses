public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var campaigns: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains: HTTP.Interface {}
