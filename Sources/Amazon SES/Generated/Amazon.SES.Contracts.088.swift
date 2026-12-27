public import HTTP
public import HTTP_Router_Interface
public import Interface

extension AmazonSESContracts.API.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Email: Email.Interface, Sendable {
        public protocol Interface {
            var identity: AmazonSESContracts.API.V2.Email.Identity { get }
            var metrics: AmazonSESContracts.API.V2.Email.Metrics { get }
            var exportJobs: AmazonSESContracts.API.V2.Email.ExportJobs { get }
            var configurationSets: AmazonSESContracts.API.V2.Email.ConfigurationSets { get }
            var contactLists: AmazonSESContracts.API.V2.Email.ContactLists { get }
            var customVerificationEmailTemplates: AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates { get }
            var dedicatedIpPools: AmazonSESContracts.API.V2.Email.DedicatedIpPools { get }
            var deliverabilityDashboard: AmazonSESContracts.API.V2.Email.DeliverabilityDashboard { get }
            var identities: AmazonSESContracts.API.V2.Email.Identities { get }
            var templates: AmazonSESContracts.API.V2.Email.Templates { get }
            var importJobs: AmazonSESContracts.API.V2.Email.ImportJobs { get }
            var multiRegionEndpoints: AmazonSESContracts.API.V2.Email.MultiRegionEndpoints { get }
            var tenants: AmazonSESContracts.API.V2.Email.Tenants { get }
            var suppression: AmazonSESContracts.API.V2.Email.Suppression { get }
            var account: AmazonSESContracts.API.V2.Email.Account { get }
            var dedicatedIps: AmazonSESContracts.API.V2.Email.DedicatedIps { get }
            var emailAddressInsights: AmazonSESContracts.API.V2.Email.EmailAddressInsights { get }
            var vdm: AmazonSESContracts.API.V2.Email.Vdm { get }
            var insights: AmazonSESContracts.API.V2.Email.Insights { get }
            var reputation: AmazonSESContracts.API.V2.Email.Reputation { get }
            var listConfigurationSets: AmazonSESContracts.API.V2.Email.ListConfigurationSets { get }
            var listIdentities: AmazonSESContracts.API.V2.Email.ListIdentities { get }
            var listExportJobs: AmazonSESContracts.API.V2.Email.ListExportJobs { get }
            var resources: AmazonSESContracts.API.V2.Email.Resources { get }
            var tags: AmazonSESContracts.API.V2.Email.Tags { get }
            var tenant: AmazonSESContracts.API.V2.Email.Tenant { get }
            var outboundBulkEmails: AmazonSESContracts.API.V2.Email.OutboundBulkEmails { get }
            var outboundCustomVerificationEmails: AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails { get }
            var outboundEmails: AmazonSESContracts.API.V2.Email.OutboundEmails { get }
            var updateConfigurationSets: AmazonSESContracts.API.V2.Email.UpdateConfigurationSets { get }
        }
    }
}

extension AmazonSESContracts.API.V2.Email: HTTP.Interface {}
