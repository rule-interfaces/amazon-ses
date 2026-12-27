#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SES
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.DisassociateEmailIdentityCertificate.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.DisassociateEmailIdentityCertificate.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identity.Certificates.List.ListEmailIdentityCertificates.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identity.Certificates.List.ListEmailIdentityCertificates.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identity.Certificates.AssociateEmailIdentityCertificate.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identity.Certificates.AssociateEmailIdentityCertificate.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Metrics.Batch.BatchGetMetricData.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Metrics.Batch.BatchGetMetricData.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ExportJobs.Cancel.CancelExportJob.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ExportJobs.Cancel.CancelExportJob.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ExportJobs.CreateExportJob.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.ExportJobs.CreateExportJob.route) }
            Self.record("AmazonSESContracts.API.V2.Email.ExportJobs.GetExportJob.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.ExportJobs.GetExportJob.route) }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.GetConfigurationSetEventDestinations.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.GetConfigurationSetEventDestinations.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.CreateConfigurationSetEventDestination.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.CreateConfigurationSetEventDestination.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.UpdateConfigurationSetEventDestination.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.UpdateConfigurationSetEventDestination.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.DeleteConfigurationSetEventDestination.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.DeleteConfigurationSetEventDestination.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.PutConfigurationSetArchivingOptions.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.PutConfigurationSetArchivingOptions.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.PutConfigurationSetDeliveryOptions.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.PutConfigurationSetDeliveryOptions.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.PutConfigurationSetReputationOptions.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.PutConfigurationSetReputationOptions.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.PutConfigurationSetSendingOptions.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.PutConfigurationSetSendingOptions.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.PutConfigurationSetSuppressionOptions.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.PutConfigurationSetSuppressionOptions.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.PutConfigurationSetTrackingOptions.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.PutConfigurationSetTrackingOptions.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.PutConfigurationSetVdmOptions.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.PutConfigurationSetVdmOptions.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.CreateConfigurationSet.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.CreateConfigurationSet.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.GetConfigurationSet.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.GetConfigurationSet.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ConfigurationSets.DeleteConfigurationSet.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ConfigurationSets.DeleteConfigurationSet.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.ListContacts.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.ListContacts.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.Contacts.CreateContact.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.Contacts.CreateContact.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.Contacts.GetContact.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.Contacts.GetContact.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.Contacts.UpdateContact.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.Contacts.UpdateContact.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.Contacts.DeleteContact.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.Contacts.DeleteContact.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.ListContactLists.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.ListContactLists.route) }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.CreateContactList.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.CreateContactList.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.GetContactList.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.GetContactList.route) }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.UpdateContactList.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.UpdateContactList.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ContactLists.DeleteContactList.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ContactLists.DeleteContactList.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.ListCustomVerificationEmailTemplates.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.ListCustomVerificationEmailTemplates.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.CreateCustomVerificationEmailTemplate.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.CreateCustomVerificationEmailTemplate.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.GetCustomVerificationEmailTemplate.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.GetCustomVerificationEmailTemplate.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.UpdateCustomVerificationEmailTemplate.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.UpdateCustomVerificationEmailTemplate.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.DeleteCustomVerificationEmailTemplate.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.DeleteCustomVerificationEmailTemplate.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.PutDedicatedIpPoolScalingAttributes.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.PutDedicatedIpPoolScalingAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DedicatedIpPools.ListDedicatedIpPools.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DedicatedIpPools.ListDedicatedIpPools.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DedicatedIpPools.CreateDedicatedIpPool.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DedicatedIpPools.CreateDedicatedIpPool.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DedicatedIpPools.GetDedicatedIpPool.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DedicatedIpPools.GetDedicatedIpPool.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DedicatedIpPools.DeleteDedicatedIpPool.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DedicatedIpPools.DeleteDedicatedIpPool.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.CreateDeliverabilityTestReport.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.CreateDeliverabilityTestReport.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.GetBlacklistReports.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.GetBlacklistReports.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.GetDeliverabilityTestReport.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.GetDeliverabilityTestReport.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.ListDeliverabilityTestReports.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.ListDeliverabilityTestReports.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Campaigns.GetDomainDeliverabilityCampaign.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Campaigns.GetDomainDeliverabilityCampaign.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.GetDomainStatisticsReport.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.GetDomainStatisticsReport.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.ListDomainDeliverabilityCampaigns.route", expected: 4) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.ListDomainDeliverabilityCampaigns.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.GetDeliverabilityDashboardOptions.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.GetDeliverabilityDashboardOptions.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.PutDeliverabilityDashboardOption.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.PutDeliverabilityDashboardOption.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("AmazonSESContracts.API.V2.Email.Identities.Policies.CreateEmailIdentityPolicy.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.Policies.CreateEmailIdentityPolicy.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.Policies.UpdateEmailIdentityPolicy.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.Policies.UpdateEmailIdentityPolicy.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.Policies.DeleteEmailIdentityPolicy.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.Policies.DeleteEmailIdentityPolicy.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.Policies.GetEmailIdentityPolicies.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.Policies.GetEmailIdentityPolicies.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.PutEmailIdentityConfigurationSetAttributes.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.PutEmailIdentityConfigurationSetAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing.PutEmailIdentityDkimSigningAttributes.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing.PutEmailIdentityDkimSigningAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.Dkim.PutEmailIdentityDkimAttributes.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.Dkim.PutEmailIdentityDkimAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.Feedback.PutEmailIdentityFeedbackAttributes.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.Feedback.PutEmailIdentityFeedbackAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.MailFrom.PutEmailIdentityMailFromAttributes.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.MailFrom.PutEmailIdentityMailFromAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.CreateDnsSetupUrl.route", expected: 3) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.CreateDnsSetupUrl.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.CreateEmailIdentity.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.CreateEmailIdentity.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.GetEmailIdentity.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.GetEmailIdentity.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Identities.DeleteEmailIdentity.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Identities.DeleteEmailIdentity.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Templates.ListEmailTemplates.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Templates.ListEmailTemplates.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Templates.CreateEmailTemplate.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Templates.CreateEmailTemplate.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Templates.GetEmailTemplate.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Templates.GetEmailTemplate.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Templates.UpdateEmailTemplate.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Templates.UpdateEmailTemplate.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Templates.DeleteEmailTemplate.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Templates.DeleteEmailTemplate.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Templates.TestRenderEmailTemplate.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Templates.TestRenderEmailTemplate.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ImportJobs.List.ListImportJobs.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ImportJobs.List.ListImportJobs.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ImportJobs.CreateImportJob.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.ImportJobs.CreateImportJob.route) }
            Self.record("AmazonSESContracts.API.V2.Email.ImportJobs.GetImportJob.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.ImportJobs.GetImportJob.route) }
            Self.record("AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.ListMultiRegionEndpoints.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.ListMultiRegionEndpoints.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.CreateMultiRegionEndpoint.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.CreateMultiRegionEndpoint.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.GetMultiRegionEndpoint.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.GetMultiRegionEndpoint.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.DeleteMultiRegionEndpoint.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.DeleteMultiRegionEndpoint.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.DeleteTenantResourceAssociation.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.DeleteTenantResourceAssociation.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Tenants.Resources.List.ListTenantResources.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Tenants.Resources.List.ListTenantResources.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Tenants.Resources.CreateTenantResourceAssociation.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Tenants.Resources.CreateTenantResourceAssociation.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Tenants.Delete.DeleteTenant.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Tenants.Delete.DeleteTenant.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Tenants.Get.GetTenant.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Tenants.Get.GetTenant.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Tenants.List.ListTenants.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Tenants.List.ListTenants.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Tenants.CreateTenant.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Tenants.CreateTenant.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Suppression.Addresses.GetSuppressedDestination.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Suppression.Addresses.GetSuppressedDestination.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Suppression.Addresses.DeleteSuppressedDestination.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Suppression.Addresses.DeleteSuppressedDestination.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Suppression.Addresses.ListSuppressedDestinations.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Suppression.Addresses.ListSuppressedDestinations.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Suppression.Addresses.PutSuppressedDestination.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Suppression.Addresses.PutSuppressedDestination.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.PutAccountDedicatedIpWarmupAttributes.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.PutAccountDedicatedIpWarmupAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Account.Delivery.PutAccountDeliveryAttributes.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Account.Delivery.PutAccountDeliveryAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Account.Details.PutAccountDetails.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Account.Details.PutAccountDetails.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Account.PricingAttributes.PutAccountPricingAttributes.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Account.PricingAttributes.PutAccountPricingAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Account.Sending.PutAccountSendingAttributes.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Account.Sending.PutAccountSendingAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Account.Suppression.PutAccountSuppressionAttributes.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Account.Suppression.PutAccountSuppressionAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Account.Vdm.PutAccountVdmAttributes.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Account.Vdm.PutAccountVdmAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Account.GetAccount.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Account.GetAccount.route) }
            Self.record("AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.PutDedicatedIpInPool.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.PutDedicatedIpInPool.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.PutDedicatedIpWarmupAttributes.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.PutDedicatedIpWarmupAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.DedicatedIps.GetDedicatedIp.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.DedicatedIps.GetDedicatedIp.route) }
            Self.record("AmazonSESContracts.API.V2.Email.DedicatedIps.GetDedicatedIps.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.DedicatedIps.GetDedicatedIps.route) }
            Self.record("AmazonSESContracts.API.V2.Email.EmailAddressInsights.GetEmailAddressInsights.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.EmailAddressInsights.GetEmailAddressInsights.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("AmazonSESContracts.API.V2.Email.Vdm.Health.GetHealth.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Vdm.Health.GetHealth.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.ListRecommendationEvents.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.ListRecommendationEvents.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Vdm.Recommendations.GetRecommendation.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Vdm.Recommendations.GetRecommendation.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Vdm.Recommendations.UpdateRecommendation.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Vdm.Recommendations.UpdateRecommendation.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Vdm.Recommendations.ListRecommendations.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Vdm.Recommendations.ListRecommendations.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Insights.GetMessageInsights.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Insights.GetMessageInsights.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.UpdateReputationEntityCustomerManagedStatus.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.UpdateReputationEntityCustomerManagedStatus.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.UpdateReputationEntityPolicy.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.UpdateReputationEntityPolicy.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Reputation.Entities.GetReputationEntity.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Reputation.Entities.GetReputationEntity.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Reputation.Entities.ListReputationEntities.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Reputation.Entities.ListReputationEntities.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ListConfigurationSets.ListConfigurationSets.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ListConfigurationSets.ListConfigurationSets.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ListIdentities.ListEmailIdentities.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.ListIdentities.ListEmailIdentities.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.ListExportJobs.ListExportJobs.route", expected: 3) { Benchmark.consume(AmazonSESContracts.API.V2.Email.ListExportJobs.ListExportJobs.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Resources.Tenants.List.ListResourceTenants.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Resources.Tenants.List.ListResourceTenants.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.Tags.ListTagsForResource.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Tags.ListTagsForResource.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Tags.TagResource.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Tags.TagResource.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Tags.UntagResource.route", expected: 4) { Benchmark.consume(AmazonSESContracts.API.V2.Email.Tags.UntagResource.route) }
            Self.record("AmazonSESContracts.API.V2.Email.Tenant.Suppression.PutTenantSuppressionAttributes.route", expected: 2) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.Tenant.Suppression.PutTenantSuppressionAttributes.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.OutboundBulkEmails.SendBulkEmail.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.OutboundBulkEmails.SendBulkEmail.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.SendCustomVerificationEmail.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.SendCustomVerificationEmail.route)
            }
            Self.record("AmazonSESContracts.API.V2.Email.OutboundEmails.SendEmail.route", expected: 2) { Benchmark.consume(AmazonSESContracts.API.V2.Email.OutboundEmails.SendEmail.route) }
            Self.record("AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.UpdateConfigurationSet.route", expected: 3) {
                Benchmark.consume(AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.UpdateConfigurationSet.route)
            }
        }
    }
#endif
