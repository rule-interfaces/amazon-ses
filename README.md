# amazon-ses

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon's Simple Email Service (SES) as a typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-ses", branch: "main")`
- `.product(name: "Amazon SES", package: "amazon-ses")`
- `.product(name: "Amazon SES HTTP Client", package: "amazon-ses")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon SES Test Support", package: "amazon-ses")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Amazon SES` (library)
- `Amazon SES HTTP Client` (library)
- `Amazon SES Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Amazon_SES

- `Amazon.SES.API` (typealias)
- `Amazon.SES.Path` (struct)
- `Amazon.SES.Path.V2` (struct)
- `Amazon.SES.Path.V2.Email` (struct)
- `Amazon.SES.Path.V2.Email.Account` (struct)
- `Amazon.SES.Path.V2.Email.Account.DedicatedIps` (struct)
- `Amazon.SES.Path.V2.Email.Account.DedicatedIps.Warmup` (struct)
- `Amazon.SES.Path.V2.Email.Account.Delivery` (struct)
- `Amazon.SES.Path.V2.Email.Account.Details` (struct)
- `Amazon.SES.Path.V2.Email.Account.PricingAttributes` (struct)
- `Amazon.SES.Path.V2.Email.Account.Sending` (struct)
- `Amazon.SES.Path.V2.Email.Account.Suppression` (struct)
- `Amazon.SES.Path.V2.Email.Account.Vdm` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet.ArchivingOptions` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet.DeliveryOptions` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestination` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestinations` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet.ReputationOptions` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet.Sending` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet.SuppressionOptions` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet.TrackingOptions` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSet.VdmOptions` (struct)
- `Amazon.SES.Path.V2.Email.ConfigurationSets` (struct)
- `Amazon.SES.Path.V2.Email.ContactList` (struct)
- `Amazon.SES.Path.V2.Email.ContactList.Contacts` (struct)
- `Amazon.SES.Path.V2.Email.ContactList.Contacts.List` (struct)
- `Amazon.SES.Path.V2.Email.ContactList.EmailAddress` (struct)
- `Amazon.SES.Path.V2.Email.ContactLists` (struct)
- `Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates` (struct)
- `Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates.Item` (struct)
- `Amazon.SES.Path.V2.Email.DedicatedIpPools` (struct)
- `Amazon.SES.Path.V2.Email.DedicatedIps` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.BlacklistReport` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Campaign` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Campaigns` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Domain` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Domains` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Report` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.StatisticsReport` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.SubscribedDomain` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.SubscribedDomain.Campaigns` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Test` (struct)
- `Amazon.SES.Path.V2.Email.DeliverabilityDashboard.TestReports` (struct)
- `Amazon.SES.Path.V2.Email.EmailAddressInsights` (struct)
- `Amazon.SES.Path.V2.Email.EmailIdentity` (struct)
- `Amazon.SES.Path.V2.Email.EmailIdentity.ConfigurationSet` (struct)
- `Amazon.SES.Path.V2.Email.EmailIdentity.Dkim` (struct)
- `Amazon.SES.Path.V2.Email.EmailIdentity.Dkim.Signing` (struct)
- `Amazon.SES.Path.V2.Email.EmailIdentity.Feedback` (struct)
- `Amazon.SES.Path.V2.Email.EmailIdentity.MailFrom` (struct)
- `Amazon.SES.Path.V2.Email.EmailIdentity.Policies` (struct)
- `Amazon.SES.Path.V2.Email.EmailIdentity.Policy` (struct)
- `Amazon.SES.Path.V2.Email.Endpoint` (struct)
- `Amazon.SES.Path.V2.Email.ExportJobs` (struct)
- `Amazon.SES.Path.V2.Email.ExportJobs.Item` (struct)
- `Amazon.SES.Path.V2.Email.ExportJobs.Item.Cancel` (struct)
- `Amazon.SES.Path.V2.Email.Identities` (struct)
- `Amazon.SES.Path.V2.Email.Identity` (struct)
- `Amazon.SES.Path.V2.Email.Identity.Certificates` (struct)
- `Amazon.SES.Path.V2.Email.Identity.Certificates.Delete` (struct)
- `Amazon.SES.Path.V2.Email.Identity.Certificates.List` (struct)
- `Amazon.SES.Path.V2.Email.ImportJobs` (struct)
- `Amazon.SES.Path.V2.Email.ImportJobs.Item` (struct)
- `Amazon.SES.Path.V2.Email.ImportJobs.List` (struct)
- `Amazon.SES.Path.V2.Email.Insights` (struct)
- `Amazon.SES.Path.V2.Email.Ip` (struct)
- `Amazon.SES.Path.V2.Email.Ip.Pool` (struct)
- `Amazon.SES.Path.V2.Email.Ip.Warmup` (struct)
- `Amazon.SES.Path.V2.Email.ListConfigurationSets` (struct)
- `Amazon.SES.Path.V2.Email.ListExportJobs` (struct)
- `Amazon.SES.Path.V2.Email.ListIdentities` (struct)
- `Amazon.SES.Path.V2.Email.Message` (struct)
- `Amazon.SES.Path.V2.Email.Metrics` (struct)
- `Amazon.SES.Path.V2.Email.Metrics.Batch` (struct)
- `Amazon.SES.Path.V2.Email.MultiRegionEndpoints` (struct)
- `Amazon.SES.Path.V2.Email.OutboundBulkEmails` (struct)
- `Amazon.SES.Path.V2.Email.OutboundCustomVerificationEmails` (struct)
- `Amazon.SES.Path.V2.Email.OutboundEmails` (struct)
- `Amazon.SES.Path.V2.Email.Pool` (struct)
- `Amazon.SES.Path.V2.Email.Pool.Scaling` (struct)
- `Amazon.SES.Path.V2.Email.Reputation` (struct)
- `Amazon.SES.Path.V2.Email.Reputation.Entities` (struct)
- `Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference` (struct)
- `Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.CustomerManagedStatus` (struct)
- `Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.Policy` (struct)
- `Amazon.SES.Path.V2.Email.Resources` (struct)
- `Amazon.SES.Path.V2.Email.Resources.Tenants` (struct)
- `Amazon.SES.Path.V2.Email.Resources.Tenants.List` (struct)
- `Amazon.SES.Path.V2.Email.Suppression` (struct)
- `Amazon.SES.Path.V2.Email.Suppression.Addresses` (struct)
- `Amazon.SES.Path.V2.Email.Suppression.EmailAddress` (struct)
- `Amazon.SES.Path.V2.Email.Tags` (struct)
- `Amazon.SES.Path.V2.Email.Templates` (struct)
- `Amazon.SES.Path.V2.Email.Templates.Item` (struct)
- `Amazon.SES.Path.V2.Email.Tenant` (struct)
- `Amazon.SES.Path.V2.Email.Tenant.Suppression` (struct)
- `Amazon.SES.Path.V2.Email.Tenants` (struct)
- `Amazon.SES.Path.V2.Email.Tenants.Delete` (struct)
- `Amazon.SES.Path.V2.Email.Tenants.Get` (struct)
- `Amazon.SES.Path.V2.Email.Tenants.List` (struct)
- `Amazon.SES.Path.V2.Email.Tenants.Resources` (struct)
- `Amazon.SES.Path.V2.Email.Tenants.Resources.Delete` (struct)
- `Amazon.SES.Path.V2.Email.Tenants.Resources.List` (struct)
- `Amazon.SES.Path.V2.Email.UpdateConfigurationSets` (struct)
- `Amazon.SES.Path.V2.Email.Vdm` (struct)
- `Amazon.SES.Path.V2.Email.Vdm.Health` (struct)
- `Amazon.SES.Path.V2.Email.Vdm.Recommendation` (struct)
- `Amazon.SES.Path.V2.Email.Vdm.Recommendation.Events` (struct)
- `Amazon.SES.Path.V2.Email.Vdm.Recommendation.Events.List` (struct)
- `Amazon.SES.Path.V2.Email.Vdm.Recommendations` (struct)
- `AmazonSESContracts` (enum)
- `AmazonSESContracts.API` (struct)
- `AmazonSESContracts.API.Interface` (protocol)
- `AmazonSESContracts.API.V2` (struct)
- `AmazonSESContracts.API.V2.Email` (struct)
- `AmazonSESContracts.API.V2.Email.Account` (struct)
- `AmazonSESContracts.API.V2.Email.Account.DedicatedIps` (struct)
- `AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup` (struct)
- `AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup.Request.PutAccountDedicatedIpWarmupAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Delivery` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Delivery.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Account.Delivery.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Delivery.Request.PutAccountDeliveryAttributes.SharedPoolDeliveryMode` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Details` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Details.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Account.Details.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.ContactLanguage` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Details.Request.PutAccountDetails.MailType` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Account.PricingAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Account.PricingAttributes.Request.PutAccountPricingAttributes.Plan` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Sending` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Sending.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Account.Sending.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Sending.Request.PutAccountSendingAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Suppression` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Suppression.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Account.Suppression.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Suppression.Request.PutAccountSuppressionAttributes.SuppressedReasons` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Vdm` (struct)
- `AmazonSESContracts.API.V2.Email.Account.Vdm.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Account.Vdm.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Account.Vdm.Request.PutAccountVdmAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions.Request.PutConfigurationSetArchivingOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.SharedPoolDeliveryMode` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions.Request.PutConfigurationSetDeliveryOptions.TlsPolicy` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request.CreateConfigurationSetEventDestination` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations.Request.UpdateConfigurationSetEventDestination` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions.Request.PutConfigurationSetReputationOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.Request.CreateConfigurationSet` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending.Request.PutConfigurationSetSendingOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressedReasons` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions.Request.PutConfigurationSetSuppressionOptions.SuppressionScope` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions.Request.PutConfigurationSetTrackingOptions.HttpsPolicy` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions.Request.PutConfigurationSetVdmOptions` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List.Request.ListContacts` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.CreateContact.DefaultSubscriptionStatus` (enum)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.Request.UpdateContact.DefaultSubscriptionStatus` (enum)
- `AmazonSESContracts.API.V2.Email.ContactLists.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ContactLists.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists.Request.CreateContactList.AttributesSchema` (enum)
- `AmazonSESContracts.API.V2.Email.ContactLists.Request.ListContactListsQuery` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList` (struct)
- `AmazonSESContracts.API.V2.Email.ContactLists.Request.UpdateContactList.AttributesSchema` (enum)
- `AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates` (struct)
- `AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request` (enum)
- `AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.CreateCustomVerificationEmailTemplate` (struct)
- `AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.ListCustomVerificationEmailTemplatesQuery` (struct)
- `AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates.Request.UpdateCustomVerificationEmailTemplate` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.CreateDedicatedIpPool.ScalingMode` (enum)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Request.ListDedicatedIpPoolsQuery` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling.Request.PutDedicatedIpPoolScalingAttributes.ScalingMode` (enum)
- `AmazonSESContracts.API.V2.Email.DedicatedIps` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Pool` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Pool.Request.PutDedicatedIpInPool` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Request.GetDedicatedIpsQuery` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup` (struct)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup.Request.PutDedicatedIpWarmupAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport.Request.GetBlacklistReportsQuery` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Campaigns` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Campaigns.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns.Request.ListDomainDeliverabilityCampaignsQuery` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Request.PutDeliverabilityDashboardOption` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport.Request.GetDomainStatisticsReportQuery` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test.Request.CreateDeliverabilityTestReport` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports` (struct)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.Request` (enum)
- `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports.Request.ListDeliverabilityTestReportsQuery` (struct)
- `AmazonSESContracts.API.V2.Email.EmailAddressInsights` (struct)
- `AmazonSESContracts.API.V2.Email.EmailAddressInsights.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.EmailAddressInsights.Request` (enum)
- `AmazonSESContracts.API.V2.Email.EmailAddressInsights.Request.GetEmailAddressInsights` (struct)
- `AmazonSESContracts.API.V2.Email.ExportJobs` (struct)
- `AmazonSESContracts.API.V2.Email.ExportJobs.Cancel` (struct)
- `AmazonSESContracts.API.V2.Email.ExportJobs.Cancel.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ExportJobs.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ExportJobs.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ExportJobs.Request.CreateExportJob` (struct)
- `AmazonSESContracts.API.V2.Email.Identities` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet.Request.PutEmailIdentityConfigurationSetAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Dkim` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Dkim.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identities.Dkim.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identities.Dkim.Request.PutEmailIdentityDkimAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing.Request.PutEmailIdentityDkimSigningAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing.Request.PutEmailIdentityDkimSigningAttributes.SigningAttributesOrigin` (enum)
- `AmazonSESContracts.API.V2.Email.Identities.Feedback` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Feedback.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identities.Feedback.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identities.Feedback.Request.PutEmailIdentityFeedbackAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identities.MailFrom` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.MailFrom.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.MailFrom.Request.PutEmailIdentityMailFromAttributes.BehaviorOnMxFailure` (enum)
- `AmazonSESContracts.API.V2.Email.Identities.Policies` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Policies.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identities.Policies.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identities.Policies.Request.CreateEmailIdentityPolicy` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Policies.Request.UpdateEmailIdentityPolicy` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identities.Request.CreateDnsSetupUrl` (struct)
- `AmazonSESContracts.API.V2.Email.Identities.Request.CreateEmailIdentity` (struct)
- `AmazonSESContracts.API.V2.Email.Identity` (struct)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates` (struct)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete` (struct)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete.Request.DisassociateEmailIdentityCertificate` (struct)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.List` (struct)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.List.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.List.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.List.Request.ListEmailIdentityCertificates` (struct)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Identity.Certificates.Request.AssociateEmailIdentityCertificate` (struct)
- `AmazonSESContracts.API.V2.Email.Identity.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ImportJobs` (struct)
- `AmazonSESContracts.API.V2.Email.ImportJobs.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ImportJobs.List` (struct)
- `AmazonSESContracts.API.V2.Email.ImportJobs.List.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ImportJobs.List.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs` (struct)
- `AmazonSESContracts.API.V2.Email.ImportJobs.List.Request.ListImportJobs.ImportDestinationType` (enum)
- `AmazonSESContracts.API.V2.Email.ImportJobs.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ImportJobs.Request.CreateImportJob` (struct)
- `AmazonSESContracts.API.V2.Email.Insights` (struct)
- `AmazonSESContracts.API.V2.Email.Insights.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ListConfigurationSets` (struct)
- `AmazonSESContracts.API.V2.Email.ListConfigurationSets.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ListConfigurationSets.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ListConfigurationSets.Request.ListConfigurationSets` (struct)
- `AmazonSESContracts.API.V2.Email.ListExportJobs` (struct)
- `AmazonSESContracts.API.V2.Email.ListExportJobs.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ListExportJobs.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs` (struct)
- `AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.ExportSourceType` (enum)
- `AmazonSESContracts.API.V2.Email.ListExportJobs.Request.ListExportJobs.JobStatus` (enum)
- `AmazonSESContracts.API.V2.Email.ListIdentities` (struct)
- `AmazonSESContracts.API.V2.Email.ListIdentities.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.ListIdentities.Request` (enum)
- `AmazonSESContracts.API.V2.Email.ListIdentities.Request.ListEmailIdentities` (struct)
- `AmazonSESContracts.API.V2.Email.Metrics` (struct)
- `AmazonSESContracts.API.V2.Email.Metrics.Batch` (struct)
- `AmazonSESContracts.API.V2.Email.Metrics.Batch.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Metrics.Batch.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Metrics.Batch.Request.BatchGetMetricData` (struct)
- `AmazonSESContracts.API.V2.Email.Metrics.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.MultiRegionEndpoints` (struct)
- `AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request` (enum)
- `AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request.CreateMultiRegionEndpoint` (struct)
- `AmazonSESContracts.API.V2.Email.MultiRegionEndpoints.Request.ListMultiRegionEndpointsQuery` (struct)
- `AmazonSESContracts.API.V2.Email.OutboundBulkEmails` (struct)
- `AmazonSESContracts.API.V2.Email.OutboundBulkEmails.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.OutboundBulkEmails.Request` (enum)
- `AmazonSESContracts.API.V2.Email.OutboundBulkEmails.Request.SendBulkEmail` (struct)
- `AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails` (struct)
- `AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.Request` (enum)
- `AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails.Request.SendCustomVerificationEmail` (struct)
- `AmazonSESContracts.API.V2.Email.OutboundEmails` (struct)
- `AmazonSESContracts.API.V2.Email.OutboundEmails.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.OutboundEmails.Request` (enum)
- `AmazonSESContracts.API.V2.Email.OutboundEmails.Request.SendEmail` (struct)
- `AmazonSESContracts.API.V2.Email.Reputation` (struct)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities` (struct)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus` (struct)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus` (struct)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus.SendingStatus` (enum)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy` (struct)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy.Request.UpdateReputationEntityPolicy` (struct)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Reputation.Entities.Request.ListReputationEntities` (struct)
- `AmazonSESContracts.API.V2.Email.Reputation.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Resources` (struct)
- `AmazonSESContracts.API.V2.Email.Resources.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Resources.Tenants` (struct)
- `AmazonSESContracts.API.V2.Email.Resources.Tenants.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Resources.Tenants.List` (struct)
- `AmazonSESContracts.API.V2.Email.Resources.Tenants.List.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Resources.Tenants.List.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Resources.Tenants.List.Request.ListResourceTenants` (struct)
- `AmazonSESContracts.API.V2.Email.Suppression` (struct)
- `AmazonSESContracts.API.V2.Email.Suppression.Addresses` (struct)
- `AmazonSESContracts.API.V2.Email.Suppression.Addresses.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.DeleteSuppressedDestinationQuery` (struct)
- `AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.GetSuppressedDestinationQuery` (struct)
- `AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery` (struct)
- `AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.ListSuppressedDestinationsQuery.Reason` (enum)
- `AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination` (struct)
- `AmazonSESContracts.API.V2.Email.Suppression.Addresses.Request.PutSuppressedDestination.Reason` (enum)
- `AmazonSESContracts.API.V2.Email.Suppression.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tags` (struct)
- `AmazonSESContracts.API.V2.Email.Tags.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tags.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Tags.Request.ListTagsForResourceQuery` (struct)
- `AmazonSESContracts.API.V2.Email.Tags.Request.TagResource` (struct)
- `AmazonSESContracts.API.V2.Email.Tags.Request.UntagResourceQuery` (struct)
- `AmazonSESContracts.API.V2.Email.Templates` (struct)
- `AmazonSESContracts.API.V2.Email.Templates.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Templates.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Templates.Request.CreateEmailTemplate` (struct)
- `AmazonSESContracts.API.V2.Email.Templates.Request.ListEmailTemplatesQuery` (struct)
- `AmazonSESContracts.API.V2.Email.Templates.Request.TestRenderEmailTemplate` (struct)
- `AmazonSESContracts.API.V2.Email.Templates.Request.UpdateEmailTemplate` (struct)
- `AmazonSESContracts.API.V2.Email.Tenant` (struct)
- `AmazonSESContracts.API.V2.Email.Tenant.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tenant.Suppression` (struct)
- `AmazonSESContracts.API.V2.Email.Tenant.Suppression.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes` (struct)
- `AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressedReasons` (enum)
- `AmazonSESContracts.API.V2.Email.Tenant.Suppression.Request.PutTenantSuppressionAttributes.SuppressionScope` (enum)
- `AmazonSESContracts.API.V2.Email.Tenants` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Delete` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Delete.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tenants.Delete.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Tenants.Delete.Request.DeleteTenant` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Get` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Get.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tenants.Get.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Tenants.Get.Request.GetTenant` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tenants.List` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.List.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tenants.List.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Tenants.List.Request.ListTenants` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Tenants.Request.CreateTenant` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete.Request.DeleteTenantResourceAssociation` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.List` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.List.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.List.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.List.Request.ListTenantResources` (struct)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Tenants.Resources.Request.CreateTenantResourceAssociation` (struct)
- `AmazonSESContracts.API.V2.Email.UpdateConfigurationSets` (struct)
- `AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.Request` (enum)
- `AmazonSESContracts.API.V2.Email.UpdateConfigurationSets.Request.UpdateConfigurationSet` (struct)
- `AmazonSESContracts.API.V2.Email.Vdm` (struct)
- `AmazonSESContracts.API.V2.Email.Vdm.Health` (struct)
- `AmazonSESContracts.API.V2.Email.Vdm.Health.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Vdm.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations` (struct)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events` (struct)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List` (struct)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents` (struct)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.SortOrder` (enum)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List.Request.ListRecommendationEvents.TypeValue` (enum)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Interface` (protocol)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request` (enum)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.ListRecommendations` (struct)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation` (struct)
- `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Request.UpdateRecommendation.Status` (enum)
- `AmazonSESContracts.API.V2.Interface` (protocol)

### Amazon_SES_Test_Support

- `AmazonSESContracts.API.Laws` (enum)

### Amazon_SES_Types

- `Amazon.SES` (enum)
- `Amazon.SES.AccountDetails` (struct)
- `Amazon.SES.AccountDetails.ContactLanguage` (enum)
- `Amazon.SES.AccountDetails.MailType` (enum)
- `Amazon.SES.Alternatives` (struct)
- `Amazon.SES.Alternatives.Buffer` (typealias)
- `Amazon.SES.Alternatives.Failure` (typealias)
- `Amazon.SES.Alternatives.Input` (typealias)
- `Amazon.SES.ArchivingOptions` (struct)
- `Amazon.SES.Attachment` (struct)
- `Amazon.SES.Attachment.ContentDisposition` (enum)
- `Amazon.SES.Attachment.ContentTransferEncoding` (enum)
- `Amazon.SES.BatchGetMetricDataQuery` (struct)
- `Amazon.SES.BatchGetMetricDataQuery.Metric` (enum)
- `Amazon.SES.BatchGetMetricDataQuery.Namespace` (enum)
- `Amazon.SES.BatchGetMetricDataResponse` (struct)
- `Amazon.SES.BlacklistEntry` (struct)
- `Amazon.SES.Body` (struct)
- `Amazon.SES.Bounce` (struct)
- `Amazon.SES.Bounce.BounceType` (enum)
- `Amazon.SES.BulkEmailContent` (struct)
- `Amazon.SES.BulkEmailEntry` (struct)
- `Amazon.SES.BulkEmailEntryResult` (struct)
- `Amazon.SES.BulkEmailEntryResult.Status` (enum)
- `Amazon.SES.CloudWatchDestination` (struct)
- `Amazon.SES.CloudWatchDimensionConfiguration` (struct)
- `Amazon.SES.CloudWatchDimensionConfiguration.DimensionValueSource` (enum)
- `Amazon.SES.Complaint` (struct)
- `Amazon.SES.ConfigurationOverrides` (struct)
- `Amazon.SES.ConfigurationSetListManagementOptions` (struct)
- `Amazon.SES.Contact` (struct)
- `Amazon.SES.Contact.DefaultSubscriptionStatus` (enum)
- `Amazon.SES.ContactAttributeBooleanExpression` (struct)
- `Amazon.SES.ContactAttributeBooleanExpression.Operator` (enum)
- `Amazon.SES.ContactAttributeDateExpression` (struct)
- `Amazon.SES.ContactAttributeDateExpression.Operator` (enum)
- `Amazon.SES.ContactAttributeExistenceExpression` (struct)
- `Amazon.SES.ContactAttributeExistenceExpression.Operator` (enum)
- `Amazon.SES.ContactAttributeExpression` (enum)
- `Amazon.SES.ContactAttributeFilter` (struct)
- `Amazon.SES.ContactAttributeFilter.LogicalOperator` (enum)
- `Amazon.SES.ContactAttributeFilterGroup` (struct)
- `Amazon.SES.ContactAttributeFilterGroup.LogicalOperator` (enum)
- `Amazon.SES.ContactAttributeNumberExpression` (struct)
- `Amazon.SES.ContactAttributeNumberExpression.Operator` (enum)
- `Amazon.SES.ContactAttributeStringExpression` (struct)
- `Amazon.SES.ContactAttributeStringExpression.Operator` (enum)
- `Amazon.SES.ContactAttributesSchemaDetail` (struct)
- `Amazon.SES.ContactAttributesSchemaDetail.Status` (enum)
- `Amazon.SES.ContactAttributesSchemaDetail.TypeValue` (enum)
- `Amazon.SES.ContactList` (struct)
- `Amazon.SES.ContactListDestination` (struct)
- `Amazon.SES.ContactListDestination.ContactListImportAction` (enum)
- `Amazon.SES.ContactListOptions` (enum)
- `Amazon.SES.Content` (struct)
- `Amazon.SES.CreateDeliverabilityTestReportResponse` (struct)
- `Amazon.SES.CreateDeliverabilityTestReportResponse.DeliverabilityTestStatus` (enum)
- `Amazon.SES.CreateDnsSetupUrlResponse` (struct)
- `Amazon.SES.CreateEmailIdentityResponse` (struct)
- `Amazon.SES.CreateEmailIdentityResponse.IdentityType` (enum)
- `Amazon.SES.CreateExportJobResponse` (struct)
- `Amazon.SES.CreateImportJobResponse` (struct)
- `Amazon.SES.CreateMultiRegionEndpointResponse` (struct)
- `Amazon.SES.CreateMultiRegionEndpointResponse.Status` (enum)
- `Amazon.SES.CreateTenantResponse` (struct)
- `Amazon.SES.CreateTenantResponse.SendingStatus` (enum)
- `Amazon.SES.CustomVerificationEmailTemplateMetadata` (struct)
- `Amazon.SES.DailyVolume` (struct)
- `Amazon.SES.DashboardAttributes` (struct)
- `Amazon.SES.DashboardAttributes.EngagementMetrics` (enum)
- `Amazon.SES.DashboardOptions` (struct)
- `Amazon.SES.DashboardOptions.EngagementMetrics` (enum)
- `Amazon.SES.DedicatedIp` (struct)
- `Amazon.SES.DedicatedIp.WarmupStatus` (enum)
- `Amazon.SES.DedicatedIpPool` (struct)
- `Amazon.SES.DedicatedIpPool.ScalingMode` (enum)
- `Amazon.SES.DeleteMultiRegionEndpointResponse` (struct)
- `Amazon.SES.DeleteMultiRegionEndpointResponse.Status` (enum)
- `Amazon.SES.DeliverabilityTestReport` (struct)
- `Amazon.SES.DeliverabilityTestReport.DeliverabilityTestStatus` (enum)
- `Amazon.SES.DeliveryAttributes` (struct)
- `Amazon.SES.DeliveryAttributes.SharedPoolDeliveryMode` (enum)
- `Amazon.SES.DeliveryOptions` (struct)
- `Amazon.SES.DeliveryOptions.SharedPoolDeliveryMode` (enum)
- `Amazon.SES.DeliveryOptions.TlsPolicy` (enum)
- `Amazon.SES.Destination` (struct)
- `Amazon.SES.Details` (struct)
- `Amazon.SES.DkimAttributes` (struct)
- `Amazon.SES.DkimAttributes.CurrentSigningKeyLength` (enum)
- `Amazon.SES.DkimAttributes.NextSigningKeyLength` (enum)
- `Amazon.SES.DkimAttributes.SigningAttributesOrigin` (enum)
- `Amazon.SES.DkimAttributes.Status` (enum)
- `Amazon.SES.DkimSigningAttributes` (struct)
- `Amazon.SES.DkimSigningAttributes.DomainSigningAttributesOrigin` (enum)
- `Amazon.SES.DkimSigningAttributes.NextSigningKeyLength` (enum)
- `Amazon.SES.DnsSetupBimi` (struct)
- `Amazon.SES.DnsSetupRecords` (struct)
- `Amazon.SES.DnsSetupRecordsResult` (struct)
- `Amazon.SES.DnsSetupRecordsResult.Outcome` (enum)
- `Amazon.SES.DnsSetupRecordsResult.Reason` (enum)
- `Amazon.SES.DnsSetupTracking` (struct)
- `Amazon.SES.DomainDeliverabilityCampaign` (struct)
- `Amazon.SES.DomainDeliverabilityTrackingOption` (struct)
- `Amazon.SES.DomainIspPlacement` (struct)
- `Amazon.SES.EmailAddressInsightsMailboxEvaluations` (struct)
- `Amazon.SES.EmailAddressInsightsVerdict` (struct)
- `Amazon.SES.EmailAddressInsightsVerdict.ConfidenceVerdict` (enum)
- `Amazon.SES.EmailAddressValidation` (struct)
- `Amazon.SES.EmailAddressValidation.ConfidenceVerdictThreshold` (enum)
- `Amazon.SES.EmailAddressValidation.Status` (enum)
- `Amazon.SES.EmailContent` (struct)
- `Amazon.SES.EmailInsights` (struct)
- `Amazon.SES.EmailTemplateContent` (struct)
- `Amazon.SES.EmailTemplateMetadata` (struct)
- `Amazon.SES.EventBridgeDestination` (struct)
- `Amazon.SES.EventDestination` (struct)
- `Amazon.SES.EventDestination.MatchingEventTypes` (enum)
- `Amazon.SES.EventDestinationDefinition` (struct)
- `Amazon.SES.EventDestinationDefinition.MatchingEventTypes` (enum)
- `Amazon.SES.EventDetails` (struct)
- `Amazon.SES.ExportDataSource` (struct)
- `Amazon.SES.ExportDestination` (struct)
- `Amazon.SES.ExportDestination.DataFormat` (enum)
- `Amazon.SES.ExportJobSummary` (struct)
- `Amazon.SES.ExportJobSummary.ExportSourceType` (enum)
- `Amazon.SES.ExportJobSummary.JobStatus` (enum)
- `Amazon.SES.ExportMetric` (struct)
- `Amazon.SES.ExportMetric.Aggregation` (enum)
- `Amazon.SES.ExportMetric.Name` (enum)
- `Amazon.SES.ExportStatistics` (struct)
- `Amazon.SES.Failure` (enum)
- `Amazon.SES.Failure.Reason` (struct)
- `Amazon.SES.Failure.Refusal` (struct)
- `Amazon.SES.Failure.Refusal.Body` (typealias)
- `Amazon.SES.Failure.Refusal.Buffer` (typealias)
- `Amazon.SES.Failure.Refusal.Failure` (typealias)
- `Amazon.SES.Failure.Refusal.Input` (typealias)
- `Amazon.SES.Failure.Refusal.Output` (typealias)
- `Amazon.SES.FailureInfo` (struct)
- `Amazon.SES.GetAccountResponse` (struct)
- `Amazon.SES.GetBlacklistReportsResponse` (struct)
- `Amazon.SES.GetConfigurationSetEventDestinationsResponse` (struct)
- `Amazon.SES.GetConfigurationSetResponse` (struct)
- `Amazon.SES.GetContactListResponse` (struct)
- `Amazon.SES.GetContactResponse` (struct)
- `Amazon.SES.GetContactResponse.DefaultSubscriptionStatus` (enum)
- `Amazon.SES.GetCustomVerificationEmailTemplateResponse` (struct)
- `Amazon.SES.GetDedicatedIpPoolResponse` (struct)
- `Amazon.SES.GetDedicatedIpResponse` (struct)
- `Amazon.SES.GetDedicatedIpsResponse` (struct)
- `Amazon.SES.GetDeliverabilityDashboardOptionsResponse` (struct)
- `Amazon.SES.GetDeliverabilityDashboardOptionsResponse.AccountStatus` (enum)
- `Amazon.SES.GetDeliverabilityTestReportResponse` (struct)
- `Amazon.SES.GetDomainDeliverabilityCampaignResponse` (struct)
- `Amazon.SES.GetDomainStatisticsReportResponse` (struct)
- `Amazon.SES.GetEmailAddressInsightsResponse` (struct)
- `Amazon.SES.GetEmailIdentityPoliciesResponse` (struct)
- `Amazon.SES.GetEmailIdentityResponse` (struct)
- `Amazon.SES.GetEmailIdentityResponse.IdentityType` (enum)
- `Amazon.SES.GetEmailIdentityResponse.VerificationStatus` (enum)
- `Amazon.SES.GetEmailTemplateResponse` (struct)
- `Amazon.SES.GetExportJobResponse` (struct)
- `Amazon.SES.GetExportJobResponse.ExportSourceType` (enum)
- `Amazon.SES.GetExportJobResponse.JobStatus` (enum)
- `Amazon.SES.GetHealthResponse` (struct)
- `Amazon.SES.GetHealthResponse.Status` (enum)
- `Amazon.SES.GetImportJobResponse` (struct)
- `Amazon.SES.GetImportJobResponse.JobStatus` (enum)
- `Amazon.SES.GetMessageInsightsResponse` (struct)
- `Amazon.SES.GetMultiRegionEndpointResponse` (struct)
- `Amazon.SES.GetMultiRegionEndpointResponse.Status` (enum)
- `Amazon.SES.GetRecommendationResponse` (struct)
- `Amazon.SES.GetReputationEntityResponse` (struct)
- `Amazon.SES.GetSuppressedDestinationResponse` (struct)
- `Amazon.SES.GetTenantResponse` (struct)
- `Amazon.SES.GuardianAttributes` (struct)
- `Amazon.SES.GuardianAttributes.ActionMode` (enum)
- `Amazon.SES.GuardianAttributes.OptimizedSharedDelivery` (enum)
- `Amazon.SES.GuardianOptions` (struct)
- `Amazon.SES.GuardianOptions.OptimizedSharedDelivery` (enum)
- `Amazon.SES.HealthIssue` (struct)
- `Amazon.SES.HealthVital` (struct)
- `Amazon.SES.HealthVital.Reason` (enum)
- `Amazon.SES.HealthVital.Status` (enum)
- `Amazon.SES.HealthVital.VitalName` (enum)
- `Amazon.SES.IdentityCertificate` (struct)
- `Amazon.SES.IdentityCertificate.Status` (enum)
- `Amazon.SES.IdentityInfo` (struct)
- `Amazon.SES.IdentityInfo.IdentityType` (enum)
- `Amazon.SES.IdentityInfo.VerificationStatus` (enum)
- `Amazon.SES.ImportDataSource` (struct)
- `Amazon.SES.ImportDataSource.DataFormat` (enum)
- `Amazon.SES.ImportDestination` (struct)
- `Amazon.SES.ImportJobSummary` (struct)
- `Amazon.SES.ImportJobSummary.JobStatus` (enum)
- `Amazon.SES.InboxPlacementTrackingOption` (struct)
- `Amazon.SES.InsightsEvent` (struct)
- `Amazon.SES.InsightsEvent.TypeValue` (enum)
- `Amazon.SES.IspPlacement` (struct)
- `Amazon.SES.KinesisFirehoseDestination` (struct)
- `Amazon.SES.ListConfigurationSetsResponse` (struct)
- `Amazon.SES.ListContactListsResponse` (struct)
- `Amazon.SES.ListContactsFilter` (struct)
- `Amazon.SES.ListContactsFilter.FilteredStatus` (enum)
- `Amazon.SES.ListContactsResponse` (struct)
- `Amazon.SES.ListCustomVerificationEmailTemplatesResponse` (struct)
- `Amazon.SES.ListDedicatedIpPoolsResponse` (struct)
- `Amazon.SES.ListDeliverabilityTestReportsResponse` (struct)
- `Amazon.SES.ListDomainDeliverabilityCampaignsResponse` (struct)
- `Amazon.SES.ListEmailIdentitiesResponse` (struct)
- `Amazon.SES.ListEmailIdentityCertificatesResponse` (struct)
- `Amazon.SES.ListEmailTemplatesResponse` (struct)
- `Amazon.SES.ListExportJobsResponse` (struct)
- `Amazon.SES.ListImportJobsResponse` (struct)
- `Amazon.SES.ListManagementOptions` (struct)
- `Amazon.SES.ListMultiRegionEndpointsResponse` (struct)
- `Amazon.SES.ListRecommendationEventsResponse` (struct)
- `Amazon.SES.ListRecommendationsResponse` (struct)
- `Amazon.SES.ListReputationEntitiesResponse` (struct)
- `Amazon.SES.ListResourceTenantsResponse` (struct)
- `Amazon.SES.ListSuppressedDestinationsResponse` (struct)
- `Amazon.SES.ListTagsForResourceResponse` (struct)
- `Amazon.SES.ListTenantResourcesResponse` (struct)
- `Amazon.SES.ListTenantsResponse` (struct)
- `Amazon.SES.MailFromAttributes` (struct)
- `Amazon.SES.MailFromAttributes.BehaviorOnMxFailure` (enum)
- `Amazon.SES.MailFromAttributes.MailFromDomainStatus` (enum)
- `Amazon.SES.MailboxValidation` (struct)
- `Amazon.SES.Message` (struct)
- `Amazon.SES.MessageHeader` (struct)
- `Amazon.SES.MessageInsightsDataSource` (struct)
- `Amazon.SES.MessageInsightsFilters` (struct)
- `Amazon.SES.MessageInsightsFilters.LastDeliveryEvent` (enum)
- `Amazon.SES.MessageInsightsFilters.LastEngagementEvent` (enum)
- `Amazon.SES.MessageSecurityOptions` (struct)
- `Amazon.SES.MessageTag` (struct)
- `Amazon.SES.MessageThreading` (struct)
- `Amazon.SES.MessageThreading.Status` (enum)
- `Amazon.SES.MetricDataError` (struct)
- `Amazon.SES.MetricDataError.Code` (enum)
- `Amazon.SES.MetricDataResult` (struct)
- `Amazon.SES.MetricsDataSource` (struct)
- `Amazon.SES.MetricsDataSource.Namespace` (enum)
- `Amazon.SES.MultiRegionEndpoint` (struct)
- `Amazon.SES.MultiRegionEndpoint.Status` (enum)
- `Amazon.SES.OverallVolume` (struct)
- `Amazon.SES.PinpointDestination` (struct)
- `Amazon.SES.PlacementStatistics` (struct)
- `Amazon.SES.PricingAttributes` (struct)
- `Amazon.SES.PricingAttributes.CurrentPlan` (enum)
- `Amazon.SES.PricingAttributes.NextPlan` (enum)
- `Amazon.SES.PutEmailIdentityDkimSigningAttributesResponse` (struct)
- `Amazon.SES.PutEmailIdentityDkimSigningAttributesResponse.DkimStatus` (enum)
- `Amazon.SES.RawMessage` (struct)
- `Amazon.SES.Recommendation` (struct)
- `Amazon.SES.Recommendation.Impact` (enum)
- `Amazon.SES.Recommendation.Status` (enum)
- `Amazon.SES.Recommendation.TypeValue` (enum)
- `Amazon.SES.Recommendation.Vital` (enum)
- `Amazon.SES.RecommendationAction` (struct)
- `Amazon.SES.RecommendationAction.ActionType` (enum)
- `Amazon.SES.RecommendationAction.Reversibility` (enum)
- `Amazon.SES.RecommendationAction.Status` (enum)
- `Amazon.SES.RecommendationDetails` (struct)
- `Amazon.SES.RecommendationDetails.Impact` (enum)
- `Amazon.SES.RecommendationDetails.Status` (enum)
- `Amazon.SES.RecommendationDetails.TypeValue` (enum)
- `Amazon.SES.RecommendationDetails.Vital` (enum)
- `Amazon.SES.RecommendationEvent` (struct)
- `Amazon.SES.RecommendationEvent.TypeValue` (enum)
- `Amazon.SES.ReplacementEmailContent` (struct)
- `Amazon.SES.ReplacementTemplate` (struct)
- `Amazon.SES.ReputationEntity` (struct)
- `Amazon.SES.ReputationEntity.ReputationImpact` (enum)
- `Amazon.SES.ReputationEntity.SendingStatusAggregate` (enum)
- `Amazon.SES.ReputationOptions` (struct)
- `Amazon.SES.ResourceTenantMetadata` (struct)
- `Amazon.SES.ReviewDetails` (struct)
- `Amazon.SES.ReviewDetails.Status` (enum)
- `Amazon.SES.Route` (struct)
- `Amazon.SES.RouteDetails` (struct)
- `Amazon.SES.SOARecord` (struct)
- `Amazon.SES.SendBulkEmailResponse` (struct)
- `Amazon.SES.SendCustomVerificationEmailResponse` (struct)
- `Amazon.SES.SendEmailResponse` (struct)
- `Amazon.SES.SendQuota` (struct)
- `Amazon.SES.SendingOptions` (struct)
- `Amazon.SES.SigningScheme` (enum)
- `Amazon.SES.SmimeSigningScheme` (struct)
- `Amazon.SES.SnsDestination` (struct)
- `Amazon.SES.StatusRecord` (struct)
- `Amazon.SES.StatusRecord.Status` (enum)
- `Amazon.SES.SuppressedDestination` (struct)
- `Amazon.SES.SuppressedDestination.Reason` (enum)
- `Amazon.SES.SuppressedDestinationAttributes` (struct)
- `Amazon.SES.SuppressedDestinationSummary` (struct)
- `Amazon.SES.SuppressedDestinationSummary.Reason` (enum)
- `Amazon.SES.SuppressionAttributes` (struct)
- `Amazon.SES.SuppressionAttributes.SuppressedReasons` (enum)
- `Amazon.SES.SuppressionConditionThreshold` (struct)
- `Amazon.SES.SuppressionConditionThreshold.ConditionThresholdEnabled` (enum)
- `Amazon.SES.SuppressionConfidenceThreshold` (struct)
- `Amazon.SES.SuppressionConfidenceThreshold.ConfidenceVerdictThreshold` (enum)
- `Amazon.SES.SuppressionListDestination` (struct)
- `Amazon.SES.SuppressionListDestination.SuppressionListImportAction` (enum)
- `Amazon.SES.SuppressionOptions` (struct)
- `Amazon.SES.SuppressionOptions.SuppressedReasons` (enum)
- `Amazon.SES.SuppressionOptions.SuppressionScope` (enum)
- `Amazon.SES.SuppressionValidationAttributes` (struct)
- `Amazon.SES.SuppressionValidationOptions` (struct)
- `Amazon.SES.Tag` (struct)
- `Amazon.SES.Template` (struct)
- `Amazon.SES.Tenant` (struct)
- `Amazon.SES.Tenant.SendingStatus` (enum)
- `Amazon.SES.TenantInfo` (struct)
- `Amazon.SES.TenantInfo.SendingStatus` (enum)
- `Amazon.SES.TenantResource` (struct)
- `Amazon.SES.TenantResource.ResourceType` (enum)
- `Amazon.SES.TenantSuppressionAttributes` (struct)
- `Amazon.SES.TenantSuppressionAttributes.SuppressedReasons` (enum)
- `Amazon.SES.TenantSuppressionAttributes.SuppressionScope` (enum)
- `Amazon.SES.TestRenderEmailTemplateResponse` (struct)
- `Amazon.SES.Topic` (struct)
- `Amazon.SES.Topic.DefaultSubscriptionStatus` (enum)
- `Amazon.SES.Topic.SubscriptionManagement` (enum)
- `Amazon.SES.TopicFilter` (struct)
- `Amazon.SES.TopicPreference` (struct)
- `Amazon.SES.TopicPreference.SubscriptionStatus` (enum)
- `Amazon.SES.TrackingConfigurationOverrides` (struct)
- `Amazon.SES.TrackingConfigurationOverrides.ClickTrackingEnabled` (enum)
- `Amazon.SES.TrackingConfigurationOverrides.OpenTrackingEnabled` (enum)
- `Amazon.SES.TrackingOptions` (struct)
- `Amazon.SES.TrackingOptions.HttpsPolicy` (enum)
- `Amazon.SES.VdmAttributes` (struct)
- `Amazon.SES.VdmAttributes.VdmEnabled` (enum)
- `Amazon.SES.VdmOptions` (struct)
- `Amazon.SES.VerificationInfo` (struct)
- `Amazon.SES.VerificationInfo.ErrorType` (enum)
- `Amazon.SES.VolumeStatistics` (struct)

## Operations

### `AmazonSESContracts.API.V2.Email.Account`

- `getAccount()`: `GET /v2/email/account`

### `AmazonSESContracts.API.V2.Email.Account.DedicatedIps.Warmup`

- `putAccountDedicatedIpWarmupAttributes(_:)`: `PUT /v2/email/account/dedicated-ips/warmup`

### `AmazonSESContracts.API.V2.Email.Account.Delivery`

- `putAccountDeliveryAttributes(_:)`: `POST /v2/email/account/delivery`

### `AmazonSESContracts.API.V2.Email.Account.Details`

- `putAccountDetails(_:)`: `POST /v2/email/account/details`

### `AmazonSESContracts.API.V2.Email.Account.PricingAttributes`

- `putAccountPricingAttributes(_:)`: `PUT /v2/email/account/pricing-attributes`

### `AmazonSESContracts.API.V2.Email.Account.Sending`

- `putAccountSendingAttributes(_:)`: `PUT /v2/email/account/sending`

### `AmazonSESContracts.API.V2.Email.Account.Suppression`

- `putAccountSuppressionAttributes(_:)`: `PUT /v2/email/account/suppression`

### `AmazonSESContracts.API.V2.Email.Account.Vdm`

- `putAccountVdmAttributes(_:)`: `PUT /v2/email/account/vdm`

### `AmazonSESContracts.API.V2.Email.ConfigurationSets`

- `createConfigurationSet(_:)`: `POST /v2/email/configuration-sets`
- `getConfigurationSet(configurationSetName:)`: `GET /v2/email/configuration-sets/{configurationSetName}`
- `deleteConfigurationSet(configurationSetName:)`: `DELETE /v2/email/configuration-sets/{configurationSetName}`

### `AmazonSESContracts.API.V2.Email.ConfigurationSets.ArchivingOptions`

- `putConfigurationSetArchivingOptions(configurationSetName:_:)`: `PUT /v2/email/configuration-sets/{configurationSetName}/archiving-options`

### `AmazonSESContracts.API.V2.Email.ConfigurationSets.DeliveryOptions`

- `putConfigurationSetDeliveryOptions(configurationSetName:_:)`: `PUT /v2/email/configuration-sets/{configurationSetName}/delivery-options`

### `AmazonSESContracts.API.V2.Email.ConfigurationSets.EventDestinations`

- `getConfigurationSetEventDestinations(configurationSetName:)`: `GET /v2/email/configuration-sets/{configurationSetName}/event-destinations`
- `createConfigurationSetEventDestination(configurationSetName:_:)`: `POST /v2/email/configuration-sets/{configurationSetName}/event-destinations`
- `updateConfigurationSetEventDestination(configurationSetName:eventDestinationName:_:)`: `PUT /v2/email/configuration-sets/{configurationSetName}/event-destinations/{eventDestinationName}`
- `deleteConfigurationSetEventDestination(configurationSetName:eventDestinationName:)`: `DELETE /v2/email/configuration-sets/{configurationSetName}/event-destinations/{eventDestinationName}`

### `AmazonSESContracts.API.V2.Email.ConfigurationSets.ReputationOptions`

- `putConfigurationSetReputationOptions(configurationSetName:_:)`: `PUT /v2/email/configuration-sets/{configurationSetName}/reputation-options`

### `AmazonSESContracts.API.V2.Email.ConfigurationSets.Sending`

- `putConfigurationSetSendingOptions(configurationSetName:_:)`: `PUT /v2/email/configuration-sets/{configurationSetName}/sending`

### `AmazonSESContracts.API.V2.Email.ConfigurationSets.SuppressionOptions`

- `putConfigurationSetSuppressionOptions(configurationSetName:_:)`: `PUT /v2/email/configuration-sets/{configurationSetName}/suppression-options`

### `AmazonSESContracts.API.V2.Email.ConfigurationSets.TrackingOptions`

- `putConfigurationSetTrackingOptions(configurationSetName:_:)`: `PUT /v2/email/configuration-sets/{configurationSetName}/tracking-options`

### `AmazonSESContracts.API.V2.Email.ConfigurationSets.VdmOptions`

- `putConfigurationSetVdmOptions(configurationSetName:_:)`: `PUT /v2/email/configuration-sets/{configurationSetName}/vdm-options`

### `AmazonSESContracts.API.V2.Email.ContactLists`

- `listContactLists(_:)`: `GET /v2/email/contact-lists`
- `createContactList(_:)`: `POST /v2/email/contact-lists`
- `getContactList(contactListName:)`: `GET /v2/email/contact-lists/{contactListName}`
- `updateContactList(contactListName:_:)`: `PUT /v2/email/contact-lists/{contactListName}`
- `deleteContactList(contactListName:)`: `DELETE /v2/email/contact-lists/{contactListName}`

### `AmazonSESContracts.API.V2.Email.ContactLists.Contacts`

- `createContact(contactListName:_:)`: `POST /v2/email/contact-lists/{contactListName}/contacts`
- `getContact(contactListName:emailAddress:)`: `GET /v2/email/contact-lists/{contactListName}/contacts/{emailAddress}`
- `updateContact(contactListName:emailAddress:_:)`: `PUT /v2/email/contact-lists/{contactListName}/contacts/{emailAddress}`
- `deleteContact(contactListName:emailAddress:)`: `DELETE /v2/email/contact-lists/{contactListName}/contacts/{emailAddress}`

### `AmazonSESContracts.API.V2.Email.ContactLists.Contacts.List`

- `listContacts(contactListName:_:)`: `POST /v2/email/contact-lists/{contactListName}/contacts/list`

### `AmazonSESContracts.API.V2.Email.CustomVerificationEmailTemplates`

- `listCustomVerificationEmailTemplates(_:)`: `GET /v2/email/custom-verification-email-templates`
- `createCustomVerificationEmailTemplate(_:)`: `POST /v2/email/custom-verification-email-templates`
- `getCustomVerificationEmailTemplate(templateName:)`: `GET /v2/email/custom-verification-email-templates/{templateName}`
- `updateCustomVerificationEmailTemplate(templateName:_:)`: `PUT /v2/email/custom-verification-email-templates/{templateName}`
- `deleteCustomVerificationEmailTemplate(templateName:)`: `DELETE /v2/email/custom-verification-email-templates/{templateName}`

### `AmazonSESContracts.API.V2.Email.DedicatedIpPools`

- `listDedicatedIpPools(_:)`: `GET /v2/email/dedicated-ip-pools`
- `createDedicatedIpPool(_:)`: `POST /v2/email/dedicated-ip-pools`
- `getDedicatedIpPool(poolName:)`: `GET /v2/email/dedicated-ip-pools/{poolName}`
- `deleteDedicatedIpPool(poolName:)`: `DELETE /v2/email/dedicated-ip-pools/{poolName}`

### `AmazonSESContracts.API.V2.Email.DedicatedIpPools.Scaling`

- `putDedicatedIpPoolScalingAttributes(poolName:_:)`: `PUT /v2/email/dedicated-ip-pools/{poolName}/scaling`

### `AmazonSESContracts.API.V2.Email.DedicatedIps`

- `getDedicatedIp(ip:)`: `GET /v2/email/dedicated-ips/{ip}`
- `getDedicatedIps(_:)`: `GET /v2/email/dedicated-ips`

### `AmazonSESContracts.API.V2.Email.DedicatedIps.Pool`

- `putDedicatedIpInPool(ip:_:)`: `PUT /v2/email/dedicated-ips/{ip}/pool`

### `AmazonSESContracts.API.V2.Email.DedicatedIps.Warmup`

- `putDedicatedIpWarmupAttributes(ip:_:)`: `PUT /v2/email/dedicated-ips/{ip}/warmup`

### `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard`

- `getDeliverabilityDashboardOptions()`: `GET /v2/email/deliverability-dashboard`
- `putDeliverabilityDashboardOption(_:)`: `PUT /v2/email/deliverability-dashboard`

### `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.BlacklistReport`

- `getBlacklistReports(_:)`: `GET /v2/email/deliverability-dashboard/blacklist-report`

### `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Campaigns`

- `getDomainDeliverabilityCampaign(campaignId:)`: `GET /v2/email/deliverability-dashboard/campaigns/{campaignId}`

### `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Domains.Campaigns`

- `listDomainDeliverabilityCampaigns(subscribedDomain:_:)`: `GET /v2/email/deliverability-dashboard/domains/{subscribedDomain}/campaigns`

### `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.StatisticsReport`

- `getDomainStatisticsReport(domain:_:)`: `GET /v2/email/deliverability-dashboard/statistics-report/{domain}`

### `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.Test`

- `createDeliverabilityTestReport(_:)`: `POST /v2/email/deliverability-dashboard/test`

### `AmazonSESContracts.API.V2.Email.DeliverabilityDashboard.TestReports`

- `getDeliverabilityTestReport(reportId:)`: `GET /v2/email/deliverability-dashboard/test-reports/{reportId}`
- `listDeliverabilityTestReports(_:)`: `GET /v2/email/deliverability-dashboard/test-reports`

### `AmazonSESContracts.API.V2.Email.EmailAddressInsights`

- `getEmailAddressInsights(_:)`: `POST /v2/email/email-address-insights`

### `AmazonSESContracts.API.V2.Email.ExportJobs`

- `createExportJob(_:)`: `POST /v2/email/export-jobs`
- `getExportJob(jobId:)`: `GET /v2/email/export-jobs/{jobId}`

### `AmazonSESContracts.API.V2.Email.ExportJobs.Cancel`

- `cancelExportJob(jobId:)`: `PUT /v2/email/export-jobs/{jobId}/cancel`

### `AmazonSESContracts.API.V2.Email.Identities`

- `createDnsSetupUrl(emailIdentity:_:)`: `POST /v2/email/identities/{emailIdentity}/dns-setup-url`
- `createEmailIdentity(_:)`: `POST /v2/email/identities`
- `getEmailIdentity(emailIdentity:)`: `GET /v2/email/identities/{emailIdentity}`
- `deleteEmailIdentity(emailIdentity:)`: `DELETE /v2/email/identities/{emailIdentity}`

### `AmazonSESContracts.API.V2.Email.Identities.ConfigurationSet`

- `putEmailIdentityConfigurationSetAttributes(emailIdentity:_:)`: `PUT /v2/email/identities/{emailIdentity}/configuration-set`

### `AmazonSESContracts.API.V2.Email.Identities.Dkim`

- `putEmailIdentityDkimAttributes(emailIdentity:_:)`: `PUT /v2/email/identities/{emailIdentity}/dkim`

### `AmazonSESContracts.API.V2.Email.Identities.Dkim.Signing`

- `putEmailIdentityDkimSigningAttributes(emailIdentity:_:)`: `PUT /v2/email/identities/{emailIdentity}/dkim/signing`

### `AmazonSESContracts.API.V2.Email.Identities.Feedback`

- `putEmailIdentityFeedbackAttributes(emailIdentity:_:)`: `PUT /v2/email/identities/{emailIdentity}/feedback`

### `AmazonSESContracts.API.V2.Email.Identities.MailFrom`

- `putEmailIdentityMailFromAttributes(emailIdentity:_:)`: `PUT /v2/email/identities/{emailIdentity}/mail-from`

### `AmazonSESContracts.API.V2.Email.Identities.Policies`

- `createEmailIdentityPolicy(emailIdentity:policyName:_:)`: `POST /v2/email/identities/{emailIdentity}/policies/{policyName}`
- `updateEmailIdentityPolicy(emailIdentity:policyName:_:)`: `PUT /v2/email/identities/{emailIdentity}/policies/{policyName}`
- `deleteEmailIdentityPolicy(emailIdentity:policyName:)`: `DELETE /v2/email/identities/{emailIdentity}/policies/{policyName}`
- `getEmailIdentityPolicies(emailIdentity:)`: `GET /v2/email/identities/{emailIdentity}/policies`

### `AmazonSESContracts.API.V2.Email.Identity.Certificates`

- `associateEmailIdentityCertificate(_:)`: `POST /v2/email/identity/certificates`

### `AmazonSESContracts.API.V2.Email.Identity.Certificates.Delete`

- `disassociateEmailIdentityCertificate(_:)`: `POST /v2/email/identity/certificates/delete`

### `AmazonSESContracts.API.V2.Email.Identity.Certificates.List`

- `listEmailIdentityCertificates(_:)`: `POST /v2/email/identity/certificates/list`

### `AmazonSESContracts.API.V2.Email.ImportJobs`

- `createImportJob(_:)`: `POST /v2/email/import-jobs`
- `getImportJob(jobId:)`: `GET /v2/email/import-jobs/{jobId}`

### `AmazonSESContracts.API.V2.Email.ImportJobs.List`

- `listImportJobs(_:)`: `POST /v2/email/import-jobs/list`

### `AmazonSESContracts.API.V2.Email.Insights`

- `getMessageInsights(messageId:)`: `GET /v2/email/insights/{messageId}`

### `AmazonSESContracts.API.V2.Email.ListConfigurationSets`

- `listConfigurationSets(_:)`: `POST /v2/email/list-configuration-sets`

### `AmazonSESContracts.API.V2.Email.ListExportJobs`

- `listExportJobs(_:)`: `POST /v2/email/list-export-jobs`

### `AmazonSESContracts.API.V2.Email.ListIdentities`

- `listEmailIdentities(_:)`: `POST /v2/email/list-identities`

### `AmazonSESContracts.API.V2.Email.Metrics.Batch`

- `batchGetMetricData(_:)`: `POST /v2/email/metrics/batch`

### `AmazonSESContracts.API.V2.Email.MultiRegionEndpoints`

- `listMultiRegionEndpoints(_:)`: `GET /v2/email/multi-region-endpoints`
- `createMultiRegionEndpoint(_:)`: `POST /v2/email/multi-region-endpoints`
- `getMultiRegionEndpoint(endpointName:)`: `GET /v2/email/multi-region-endpoints/{endpointName}`
- `deleteMultiRegionEndpoint(endpointName:)`: `DELETE /v2/email/multi-region-endpoints/{endpointName}`

### `AmazonSESContracts.API.V2.Email.OutboundBulkEmails`

- `sendBulkEmail(_:)`: `POST /v2/email/outbound-bulk-emails`

### `AmazonSESContracts.API.V2.Email.OutboundCustomVerificationEmails`

- `sendCustomVerificationEmail(_:)`: `POST /v2/email/outbound-custom-verification-emails`

### `AmazonSESContracts.API.V2.Email.OutboundEmails`

- `sendEmail(_:)`: `POST /v2/email/outbound-emails`

### `AmazonSESContracts.API.V2.Email.Reputation.Entities`

- `getReputationEntity(reputationEntityType:reputationEntityReference:)`: `GET /v2/email/reputation/entities/{reputationEntityType}/{reputationEntityReference}`
- `listReputationEntities(_:)`: `POST /v2/email/reputation/entities`

### `AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus`

- `updateReputationEntityCustomerManagedStatus(reputationEntityType:reputationEntityReference:_:)`: `PUT /v2/email/reputation/entities/{reputationEntityType}/{reputationEntityReference}/customer-managed-status`

### `AmazonSESContracts.API.V2.Email.Reputation.Entities.Policy`

- `updateReputationEntityPolicy(reputationEntityType:reputationEntityReference:_:)`: `PUT /v2/email/reputation/entities/{reputationEntityType}/{reputationEntityReference}/policy`

### `AmazonSESContracts.API.V2.Email.Resources.Tenants.List`

- `listResourceTenants(_:)`: `POST /v2/email/resources/tenants/list`

### `AmazonSESContracts.API.V2.Email.Suppression.Addresses`

- `getSuppressedDestination(emailAddress:_:)`: `GET /v2/email/suppression/addresses/{emailAddress}`
- `deleteSuppressedDestination(emailAddress:_:)`: `DELETE /v2/email/suppression/addresses/{emailAddress}`
- `listSuppressedDestinations(_:)`: `GET /v2/email/suppression/addresses`
- `putSuppressedDestination(_:)`: `PUT /v2/email/suppression/addresses`

### `AmazonSESContracts.API.V2.Email.Tags`

- `listTagsForResource(_:)`: `GET /v2/email/tags`
- `tagResource(_:)`: `POST /v2/email/tags`
- `untagResource(_:)`: `DELETE /v2/email/tags`

### `AmazonSESContracts.API.V2.Email.Templates`

- `listEmailTemplates(_:)`: `GET /v2/email/templates`
- `createEmailTemplate(_:)`: `POST /v2/email/templates`
- `getEmailTemplate(templateName:)`: `GET /v2/email/templates/{templateName}`
- `updateEmailTemplate(templateName:_:)`: `PUT /v2/email/templates/{templateName}`
- `deleteEmailTemplate(templateName:)`: `DELETE /v2/email/templates/{templateName}`
- `testRenderEmailTemplate(templateName:_:)`: `POST /v2/email/templates/{templateName}/render`

### `AmazonSESContracts.API.V2.Email.Tenant.Suppression`

- `putTenantSuppressionAttributes(_:)`: `POST /v2/email/tenant/suppression`

### `AmazonSESContracts.API.V2.Email.Tenants`

- `createTenant(_:)`: `POST /v2/email/tenants`

### `AmazonSESContracts.API.V2.Email.Tenants.Delete`

- `deleteTenant(_:)`: `POST /v2/email/tenants/delete`

### `AmazonSESContracts.API.V2.Email.Tenants.Get`

- `getTenant(_:)`: `POST /v2/email/tenants/get`

### `AmazonSESContracts.API.V2.Email.Tenants.List`

- `listTenants(_:)`: `POST /v2/email/tenants/list`

### `AmazonSESContracts.API.V2.Email.Tenants.Resources`

- `createTenantResourceAssociation(_:)`: `POST /v2/email/tenants/resources`

### `AmazonSESContracts.API.V2.Email.Tenants.Resources.Delete`

- `deleteTenantResourceAssociation(_:)`: `POST /v2/email/tenants/resources/delete`

### `AmazonSESContracts.API.V2.Email.Tenants.Resources.List`

- `listTenantResources(_:)`: `POST /v2/email/tenants/resources/list`

### `AmazonSESContracts.API.V2.Email.UpdateConfigurationSets`

- `updateConfigurationSet(_:)`: `POST /v2/email/update-configuration-sets`

### `AmazonSESContracts.API.V2.Email.Vdm.Health`

- `getHealth()`: `GET /v2/email/vdm/health`

### `AmazonSESContracts.API.V2.Email.Vdm.Recommendations`

- `getRecommendation(recommendationId:)`: `GET /v2/email/vdm/recommendations/{recommendationId}`
- `updateRecommendation(recommendationId:_:)`: `PUT /v2/email/vdm/recommendations/{recommendationId}`
- `listRecommendations(_:)`: `POST /v2/email/vdm/recommendations`

### `AmazonSESContracts.API.V2.Email.Vdm.Recommendations.Events.List`

- `listRecommendationEvents(recommendationId:_:)`: `POST /v2/email/vdm/recommendations/{recommendationId}/events/list`

## Laws

- `Amazon.SES.API.Laws.reads(_:)`

## Left out

- Version 1 of the API, with its own operations and wire format, and sending over SMTP: this package is version 2 alone.
- The global address of a multi-region endpoint and Signature Version 4A: `endpointId` is a field of `sendEmail`, but the client signs with Version 4 for one region's address.
- The addresses of Amazon's partition in China and of its isolated regions: give `HTTP.Client.origin` an address of your own.
- Going through the pages of a list by itself: a reply holds `nextToken`, which the next call takes.
- A date of its own type in a body: a time there is a `Double`, the seconds since 1970, as Amazon sends it.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 122 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/sesv2/service/2019-09-27/sesv2-2019-09-27.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.

`swift run --traits Generator "Amazon SES Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

A call has Amazon's own operation name, and stands where its address puts it: `sendEmail` is `ses.v2.email.outboundEmails.sendEmail(_:)`. `Amazon.SES.client(credential:region:now:over:)` signs each call.

What Amazon's model calls sensitive, such as a DKIM private key, a contact's attributes and the subject of a message's insights, prints as `hidden`, and a failure holds no part of a reply it could not read. The model does not call the recipients or the body of an email sensitive: those print.
