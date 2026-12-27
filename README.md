# amazon-ses

An unofficial interface for the Amazon API. Not affiliated with Amazon.

Amazon's Simple Email Service (SES) as a typed Swift interface.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-ses", branch: "main")`
- `.product(name: "Amazon SES", package: "amazon-ses")`
- `.product(name: "Amazon SES HTTP Client", package: "amazon-ses")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon SES Test Support", package: "amazon-ses")`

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
