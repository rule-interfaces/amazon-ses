#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SES
    import Benchmark
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        // CEILING: a call writes its request, its address and its JSON body into memory from the heap.
        static let answers = Amazon.SES.API(sending: { _ in HTTP.Router.Response(status: .badRequest, headers: [], content: nil) })

        static let path = Amazon.SES.Path(answers)

        @Test
        func `Start of the chain of calls`() {
            let answers = Self.answers
            Self.record("Amazon.SES.Path.init(_:)", expected: 0) { Benchmark.consume(Amazon.SES.Path(answers)) }
        }

        @Test
        func `Steps of the chain 1`() {
            let at0 = Self.path
            let at1 = Self.path.v2
            let at2 = Self.path.v2.email
            Self.record("Amazon.SES.Path.v2", expected: 0) { Benchmark.consume(at0.v2) }
            Self.record("Amazon.SES.Path.V2.email", expected: 0) { Benchmark.consume(at1.email) }
            Self.record("Amazon.SES.Path.V2.Email.account", expected: 0) { Benchmark.consume(at2.account) }
            Self.record("Amazon.SES.Path.V2.Email.configurationSet(_:)", expected: 0) { Benchmark.consume(at2.configurationSet("value")) }
            Self.record("Amazon.SES.Path.V2.Email.configurationSets", expected: 0) { Benchmark.consume(at2.configurationSets) }
            Self.record("Amazon.SES.Path.V2.Email.contactList(_:)", expected: 0) { Benchmark.consume(at2.contactList("value")) }
            Self.record("Amazon.SES.Path.V2.Email.contactLists", expected: 0) { Benchmark.consume(at2.contactLists) }
            Self.record("Amazon.SES.Path.V2.Email.customVerificationEmailTemplates", expected: 0) { Benchmark.consume(at2.customVerificationEmailTemplates) }
            Self.record("Amazon.SES.Path.V2.Email.dedicatedIpPools", expected: 0) { Benchmark.consume(at2.dedicatedIpPools) }
            Self.record("Amazon.SES.Path.V2.Email.dedicatedIps", expected: 0) { Benchmark.consume(at2.dedicatedIps) }
            Self.record("Amazon.SES.Path.V2.Email.deliverabilityDashboard", expected: 0) { Benchmark.consume(at2.deliverabilityDashboard) }
            Self.record("Amazon.SES.Path.V2.Email.emailAddressInsights", expected: 0) { Benchmark.consume(at2.emailAddressInsights) }
            Self.record("Amazon.SES.Path.V2.Email.emailIdentity(_:)", expected: 0) { Benchmark.consume(at2.emailIdentity("value")) }
            Self.record("Amazon.SES.Path.V2.Email.endpoint(_:)", expected: 0) { Benchmark.consume(at2.endpoint("value")) }
            Self.record("Amazon.SES.Path.V2.Email.exportJobs", expected: 0) { Benchmark.consume(at2.exportJobs) }
            Self.record("Amazon.SES.Path.V2.Email.identities", expected: 0) { Benchmark.consume(at2.identities) }
            Self.record("Amazon.SES.Path.V2.Email.identity", expected: 0) { Benchmark.consume(at2.identity) }
            Self.record("Amazon.SES.Path.V2.Email.importJobs", expected: 0) { Benchmark.consume(at2.importJobs) }
            Self.record("Amazon.SES.Path.V2.Email.insights", expected: 0) { Benchmark.consume(at2.insights) }
            Self.record("Amazon.SES.Path.V2.Email.ip(_:)", expected: 0) { Benchmark.consume(at2.ip("value")) }
        }

        @Test
        func `Steps of the chain 2`() {
            let at0 = Self.path.v2.email
            let at1 = Self.path.v2.email.account
            Self.record("Amazon.SES.Path.V2.Email.listConfigurationSets", expected: 0) { Benchmark.consume(at0.listConfigurationSets) }
            Self.record("Amazon.SES.Path.V2.Email.listExportJobs", expected: 0) { Benchmark.consume(at0.listExportJobs) }
            Self.record("Amazon.SES.Path.V2.Email.listIdentities", expected: 0) { Benchmark.consume(at0.listIdentities) }
            Self.record("Amazon.SES.Path.V2.Email.message(_:)", expected: 0) { Benchmark.consume(at0.message("value")) }
            Self.record("Amazon.SES.Path.V2.Email.metrics", expected: 0) { Benchmark.consume(at0.metrics) }
            Self.record("Amazon.SES.Path.V2.Email.multiRegionEndpoints", expected: 0) { Benchmark.consume(at0.multiRegionEndpoints) }
            Self.record("Amazon.SES.Path.V2.Email.outboundBulkEmails", expected: 0) { Benchmark.consume(at0.outboundBulkEmails) }
            Self.record("Amazon.SES.Path.V2.Email.outboundCustomVerificationEmails", expected: 0) { Benchmark.consume(at0.outboundCustomVerificationEmails) }
            Self.record("Amazon.SES.Path.V2.Email.outboundEmails", expected: 0) { Benchmark.consume(at0.outboundEmails) }
            Self.record("Amazon.SES.Path.V2.Email.pool(_:)", expected: 0) { Benchmark.consume(at0.pool("value")) }
            Self.record("Amazon.SES.Path.V2.Email.reputation", expected: 0) { Benchmark.consume(at0.reputation) }
            Self.record("Amazon.SES.Path.V2.Email.resources", expected: 0) { Benchmark.consume(at0.resources) }
            Self.record("Amazon.SES.Path.V2.Email.suppression", expected: 0) { Benchmark.consume(at0.suppression) }
            Self.record("Amazon.SES.Path.V2.Email.tags", expected: 0) { Benchmark.consume(at0.tags) }
            Self.record("Amazon.SES.Path.V2.Email.templates", expected: 0) { Benchmark.consume(at0.templates) }
            Self.record("Amazon.SES.Path.V2.Email.tenant", expected: 0) { Benchmark.consume(at0.tenant) }
            Self.record("Amazon.SES.Path.V2.Email.tenants", expected: 0) { Benchmark.consume(at0.tenants) }
            Self.record("Amazon.SES.Path.V2.Email.updateConfigurationSets", expected: 0) { Benchmark.consume(at0.updateConfigurationSets) }
            Self.record("Amazon.SES.Path.V2.Email.vdm", expected: 0) { Benchmark.consume(at0.vdm) }
            Self.record("Amazon.SES.Path.V2.Email.Account.dedicatedIps", expected: 0) { Benchmark.consume(at1.dedicatedIps) }
        }

        @Test
        func `Steps of the chain 3`() {
            let at0 = Self.path.v2.email.account
            let at1 = Self.path.v2.email.account.dedicatedIps
            let at2 = Self.path.v2.email.configurationSet("value")
            let at3 = Self.path.v2.email.contactList("value")
            let at4 = Self.path.v2.email.contactList("value").contacts
            let at5 = Self.path.v2.email.customVerificationEmailTemplates
            Self.record("Amazon.SES.Path.V2.Email.Account.delivery", expected: 0) { Benchmark.consume(at0.delivery) }
            Self.record("Amazon.SES.Path.V2.Email.Account.details", expected: 0) { Benchmark.consume(at0.details) }
            Self.record("Amazon.SES.Path.V2.Email.Account.pricingAttributes", expected: 0) { Benchmark.consume(at0.pricingAttributes) }
            Self.record("Amazon.SES.Path.V2.Email.Account.sending", expected: 0) { Benchmark.consume(at0.sending) }
            Self.record("Amazon.SES.Path.V2.Email.Account.suppression", expected: 0) { Benchmark.consume(at0.suppression) }
            Self.record("Amazon.SES.Path.V2.Email.Account.vdm", expected: 0) { Benchmark.consume(at0.vdm) }
            Self.record("Amazon.SES.Path.V2.Email.Account.DedicatedIps.warmup", expected: 0) { Benchmark.consume(at1.warmup) }
            Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.archivingOptions", expected: 0) { Benchmark.consume(at2.archivingOptions) }
            Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.deliveryOptions", expected: 0) { Benchmark.consume(at2.deliveryOptions) }
            Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.eventDestination(_:)", expected: 0) { Benchmark.consume(at2.eventDestination("value")) }
            Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.eventDestinations", expected: 0) { Benchmark.consume(at2.eventDestinations) }
            Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.reputationOptions", expected: 0) { Benchmark.consume(at2.reputationOptions) }
            Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.sending", expected: 0) { Benchmark.consume(at2.sending) }
            Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.suppressionOptions", expected: 0) { Benchmark.consume(at2.suppressionOptions) }
            Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.trackingOptions", expected: 0) { Benchmark.consume(at2.trackingOptions) }
            Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.vdmOptions", expected: 0) { Benchmark.consume(at2.vdmOptions) }
            Self.record("Amazon.SES.Path.V2.Email.ContactList.contacts", expected: 0) { Benchmark.consume(at3.contacts) }
            Self.record("Amazon.SES.Path.V2.Email.ContactList.emailAddress(_:)", expected: 0) { Benchmark.consume(at3.emailAddress("value")) }
            Self.record("Amazon.SES.Path.V2.Email.ContactList.Contacts.list", expected: 0) { Benchmark.consume(at4.list) }
            Self.record("Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates.callAsFunction(_:)", expected: 0) { Benchmark.consume(at5.callAsFunction("value")) }
        }

        @Test
        func `Steps of the chain 4`() {
            let at0 = Self.path.v2.email.deliverabilityDashboard
            let at1 = Self.path.v2.email.deliverabilityDashboard.subscribedDomain("value")
            let at2 = Self.path.v2.email.emailIdentity("value")
            let at3 = Self.path.v2.email.emailIdentity("value").dkim
            let at4 = Self.path.v2.email.exportJobs
            let at5 = Self.path.v2.email.exportJobs.callAsFunction("value")
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.blacklistReport", expected: 0) { Benchmark.consume(at0.blacklistReport) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.campaign(_:)", expected: 0) { Benchmark.consume(at0.campaign("value")) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.campaigns", expected: 0) { Benchmark.consume(at0.campaigns) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.domain(_:)", expected: 0) { Benchmark.consume(at0.domain("value")) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.domains", expected: 0) { Benchmark.consume(at0.domains) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.report(_:)", expected: 0) { Benchmark.consume(at0.report("value")) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.statisticsReport", expected: 0) { Benchmark.consume(at0.statisticsReport) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.subscribedDomain(_:)", expected: 0) { Benchmark.consume(at0.subscribedDomain("value")) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.test", expected: 0) { Benchmark.consume(at0.test) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.testReports", expected: 0) { Benchmark.consume(at0.testReports) }
            Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.SubscribedDomain.campaigns", expected: 0) { Benchmark.consume(at1.campaigns) }
            Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.configurationSet", expected: 0) { Benchmark.consume(at2.configurationSet) }
            Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.dkim", expected: 0) { Benchmark.consume(at2.dkim) }
            Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.feedback", expected: 0) { Benchmark.consume(at2.feedback) }
            Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.mailFrom", expected: 0) { Benchmark.consume(at2.mailFrom) }
            Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.policies", expected: 0) { Benchmark.consume(at2.policies) }
            Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.policy(_:)", expected: 0) { Benchmark.consume(at2.policy("value")) }
            Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.Dkim.signing", expected: 0) { Benchmark.consume(at3.signing) }
            Self.record("Amazon.SES.Path.V2.Email.ExportJobs.callAsFunction(_:)", expected: 0) { Benchmark.consume(at4.callAsFunction("value")) }
            Self.record("Amazon.SES.Path.V2.Email.ExportJobs.Item.cancel", expected: 0) { Benchmark.consume(at5.cancel) }
        }

        @Test
        func `Steps of the chain 5`() {
            let at0 = Self.path.v2.email.identity
            let at1 = Self.path.v2.email.identity.certificates
            let at2 = Self.path.v2.email.importJobs
            let at3 = Self.path.v2.email.ip("value")
            let at4 = Self.path.v2.email.metrics
            let at5 = Self.path.v2.email.pool("value")
            let at6 = Self.path.v2.email.reputation
            let at7 = Self.path.v2.email.reputation.reputationEntityReference("value", "value")
            let at8 = Self.path.v2.email.resources
            let at9 = Self.path.v2.email.resources.tenants
            let at10 = Self.path.v2.email.suppression
            let at11 = Self.path.v2.email.templates
            let at12 = Self.path.v2.email.tenant
            let at13 = Self.path.v2.email.tenants
            Self.record("Amazon.SES.Path.V2.Email.Identity.certificates", expected: 0) { Benchmark.consume(at0.certificates) }
            Self.record("Amazon.SES.Path.V2.Email.Identity.Certificates.delete", expected: 0) { Benchmark.consume(at1.delete) }
            Self.record("Amazon.SES.Path.V2.Email.Identity.Certificates.list", expected: 0) { Benchmark.consume(at1.list) }
            Self.record("Amazon.SES.Path.V2.Email.ImportJobs.callAsFunction(_:)", expected: 0) { Benchmark.consume(at2.callAsFunction("value")) }
            Self.record("Amazon.SES.Path.V2.Email.ImportJobs.list", expected: 0) { Benchmark.consume(at2.list) }
            Self.record("Amazon.SES.Path.V2.Email.Ip.pool", expected: 0) { Benchmark.consume(at3.pool) }
            Self.record("Amazon.SES.Path.V2.Email.Ip.warmup", expected: 0) { Benchmark.consume(at3.warmup) }
            Self.record("Amazon.SES.Path.V2.Email.Metrics.batch", expected: 0) { Benchmark.consume(at4.batch) }
            Self.record("Amazon.SES.Path.V2.Email.Pool.scaling", expected: 0) { Benchmark.consume(at5.scaling) }
            Self.record("Amazon.SES.Path.V2.Email.Reputation.entities", expected: 0) { Benchmark.consume(at6.entities) }
            Self.record("Amazon.SES.Path.V2.Email.Reputation.reputationEntityReference(_:_:)", expected: 0) { Benchmark.consume(at6.reputationEntityReference("value", "value")) }
            Self.record("Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.customerManagedStatus", expected: 0) { Benchmark.consume(at7.customerManagedStatus) }
            Self.record("Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.policy", expected: 0) { Benchmark.consume(at7.policy) }
            Self.record("Amazon.SES.Path.V2.Email.Resources.tenants", expected: 0) { Benchmark.consume(at8.tenants) }
            Self.record("Amazon.SES.Path.V2.Email.Resources.Tenants.list", expected: 0) { Benchmark.consume(at9.list) }
            Self.record("Amazon.SES.Path.V2.Email.Suppression.addresses", expected: 0) { Benchmark.consume(at10.addresses) }
            Self.record("Amazon.SES.Path.V2.Email.Suppression.emailAddress(_:)", expected: 0) { Benchmark.consume(at10.emailAddress("value")) }
            Self.record("Amazon.SES.Path.V2.Email.Templates.callAsFunction(_:)", expected: 0) { Benchmark.consume(at11.callAsFunction("value")) }
            Self.record("Amazon.SES.Path.V2.Email.Tenant.suppression", expected: 0) { Benchmark.consume(at12.suppression) }
            Self.record("Amazon.SES.Path.V2.Email.Tenants.delete", expected: 0) { Benchmark.consume(at13.delete) }
        }

        @Test
        func `Steps of the chain 6`() {
            let at0 = Self.path.v2.email.tenants
            let at1 = Self.path.v2.email.tenants.resources
            let at2 = Self.path.v2.email.vdm
            let at3 = Self.path.v2.email.vdm.recommendation("value")
            let at4 = Self.path.v2.email.vdm.recommendation("value").events
            Self.record("Amazon.SES.Path.V2.Email.Tenants.get", expected: 0) { Benchmark.consume(at0.get) }
            Self.record("Amazon.SES.Path.V2.Email.Tenants.list", expected: 0) { Benchmark.consume(at0.list) }
            Self.record("Amazon.SES.Path.V2.Email.Tenants.resources", expected: 0) { Benchmark.consume(at0.resources) }
            Self.record("Amazon.SES.Path.V2.Email.Tenants.Resources.delete", expected: 0) { Benchmark.consume(at1.delete) }
            Self.record("Amazon.SES.Path.V2.Email.Tenants.Resources.list", expected: 0) { Benchmark.consume(at1.list) }
            Self.record("Amazon.SES.Path.V2.Email.Vdm.health", expected: 0) { Benchmark.consume(at2.health) }
            Self.record("Amazon.SES.Path.V2.Email.Vdm.recommendation(_:)", expected: 0) { Benchmark.consume(at2.recommendation("value")) }
            Self.record("Amazon.SES.Path.V2.Email.Vdm.recommendations", expected: 0) { Benchmark.consume(at2.recommendations) }
            Self.record("Amazon.SES.Path.V2.Email.Vdm.Recommendation.events", expected: 0) { Benchmark.consume(at3.events) }
            Self.record("Amazon.SES.Path.V2.Email.Vdm.Recommendation.Events.list", expected: 0) { Benchmark.consume(at4.list) }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain 1`() async {
            let at0 = Self.path.v2.email.account
            let at1 = Self.path.v2.email.account.dedicatedIps.warmup
            let at2 = Self.path.v2.email.account.delivery
            let at3 = Self.path.v2.email.account.details
            let at4 = Self.path.v2.email.account.pricingAttributes
            let at5 = Self.path.v2.email.account.sending
            let at6 = Self.path.v2.email.account.suppression
            let at7 = Self.path.v2.email.account.vdm
            let at8 = Self.path.v2.email.configurationSet("value")
            let at9 = Self.path.v2.email.configurationSet("value").archivingOptions
            let at10 = Self.path.v2.email.configurationSet("value").deliveryOptions
            let at11 = Self.path.v2.email.configurationSet("value").eventDestination("value")
            let at12 = Self.path.v2.email.configurationSet("value").eventDestinations
            let at13 = Self.path.v2.email.configurationSet("value").reputationOptions
            let at14 = Self.path.v2.email.configurationSet("value").sending
            let at15 = Self.path.v2.email.configurationSet("value").suppressionOptions
            let at16 = Self.path.v2.email.configurationSet("value").trackingOptions
            await Self.record("Amazon.SES.Path.V2.Email.Account.getAccount()", expected: 5) {
                do { Benchmark.consume(try await at0.getAccount()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Account.DedicatedIps.Warmup.putAccountDedicatedIpWarmupAttributes(autoWarmupEnabled:)", expected: 9) {
                do { Benchmark.consume(try await at1.putAccountDedicatedIpWarmupAttributes()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Account.Delivery.putAccountDeliveryAttributes(sharedPoolDeliveryMode:)", expected: 11) {
                do { Benchmark.consume(try await at2.putAccountDeliveryAttributes(sharedPoolDeliveryMode: .init(rawValue: "value"))) } catch {}
            }
            await Self.record(
                "Amazon.SES.Path.V2.Email.Account.Details.putAccountDetails(mailType:websiteUrl:contactLanguage:useCaseDescription:additionalContactEmailAddresses:productionAccessEnabled:)",
                expected: 11
            ) {
                do { Benchmark.consume(try await at3.putAccountDetails(mailType: .init(rawValue: "value"), websiteUrl: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Account.PricingAttributes.putAccountPricingAttributes(plan:)", expected: 11) {
                do { Benchmark.consume(try await at4.putAccountPricingAttributes(plan: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Account.Sending.putAccountSendingAttributes(sendingEnabled:)", expected: 9) {
                do { Benchmark.consume(try await at5.putAccountSendingAttributes()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Account.Suppression.putAccountSuppressionAttributes(suppressedReasons:validationAttributes:)", expected: 9) {
                do { Benchmark.consume(try await at6.putAccountSuppressionAttributes()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Account.Vdm.putAccountVdmAttributes(vdmAttributes:)", expected: 11) {
                do { Benchmark.consume(try await at7.putAccountVdmAttributes(vdmAttributes: .init(vdmEnabled: .init(rawValue: "value")))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.deleteConfigurationSet()", expected: 6) {
                do { Benchmark.consume(try await at8.deleteConfigurationSet()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.getConfigurationSet()", expected: 8) {
                do { Benchmark.consume(try await at8.getConfigurationSet()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.ArchivingOptions.putConfigurationSetArchivingOptions(archiveArn:)", expected: 13) {
                do { Benchmark.consume(try await at9.putConfigurationSetArchivingOptions()) } catch {}
            }
            await Self.record(
                "Amazon.SES.Path.V2.Email.ConfigurationSet.DeliveryOptions.putConfigurationSetDeliveryOptions(tlsPolicy:sendingPoolName:maxDeliverySeconds:sharedPoolDeliveryMode:)",
                expected: 14
            ) {
                do { Benchmark.consume(try await at10.putConfigurationSetDeliveryOptions()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestination.deleteConfigurationSetEventDestination()", expected: 9) {
                do { Benchmark.consume(try await at11.deleteConfigurationSetEventDestination()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestination.updateConfigurationSetEventDestination(eventDestination:)", expected: 16) {
                do { Benchmark.consume(try await at11.updateConfigurationSetEventDestination(eventDestination: .init())) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestinations.createConfigurationSetEventDestination(eventDestinationName:eventDestination:)", expected: 17) {
                do { Benchmark.consume(try await at12.createConfigurationSetEventDestination(eventDestinationName: "value", eventDestination: .init())) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.EventDestinations.getConfigurationSetEventDestinations()", expected: 8) {
                do { Benchmark.consume(try await at12.getConfigurationSetEventDestinations()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.ReputationOptions.putConfigurationSetReputationOptions(reputationMetricsEnabled:)", expected: 13) {
                do { Benchmark.consume(try await at13.putConfigurationSetReputationOptions()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.Sending.putConfigurationSetSendingOptions(sendingEnabled:)", expected: 13) {
                do { Benchmark.consume(try await at14.putConfigurationSetSendingOptions()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.SuppressionOptions.putConfigurationSetSuppressionOptions(suppressionScope:suppressedReasons:validationOptions:)", expected: 13)
            {
                do { Benchmark.consume(try await at15.putConfigurationSetSuppressionOptions()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.TrackingOptions.putConfigurationSetTrackingOptions(customRedirectDomain:httpsPolicy:)", expected: 13) {
                do { Benchmark.consume(try await at16.putConfigurationSetTrackingOptions()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain 2`() async {
            let at0 = Self.path.v2.email.configurationSet("value").vdmOptions
            let at1 = Self.path.v2.email.configurationSets
            let at2 = Self.path.v2.email.contactList("value")
            let at3 = Self.path.v2.email.contactList("value").contacts
            let at4 = Self.path.v2.email.contactList("value").contacts.list
            let at5 = Self.path.v2.email.contactList("value").emailAddress("value")
            let at6 = Self.path.v2.email.contactLists
            let at7 = Self.path.v2.email.customVerificationEmailTemplates
            let at8 = Self.path.v2.email.customVerificationEmailTemplates.callAsFunction("value")
            let at9 = Self.path.v2.email.dedicatedIpPools
            let at10 = Self.path.v2.email.dedicatedIps
            await Self.record("Amazon.SES.Path.V2.Email.ConfigurationSet.VdmOptions.putConfigurationSetVdmOptions(vdmOptions:)", expected: 13) {
                do { Benchmark.consume(try await at0.putConfigurationSetVdmOptions()) } catch {}
            }
            await Self.record(
                "Amazon.SES.Path.V2.Email.ConfigurationSets.createConfigurationSet(configurationSetName:trackingOptions:deliveryOptions:reputationOptions:sendingOptions:tags:suppressionOptions:vdmOptions:archivingOptions:messageSecurityOptions:contactListOptions:)",
                expected: 14
            ) {
                do { Benchmark.consume(try await at1.createConfigurationSet(configurationSetName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactList.deleteContactList()", expected: 5) {
                do { Benchmark.consume(try await at2.deleteContactList()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactList.getContactList()", expected: 5) {
                do { Benchmark.consume(try await at2.getContactList()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactList.updateContactList(topics:description:attributesSchema:)", expected: 10) {
                do { Benchmark.consume(try await at2.updateContactList()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactList.Contacts.createContact(emailAddress:topicPreferences:unsubscribeAll:attributesData:defaultSubscriptionStatus:)", expected: 14) {
                do { Benchmark.consume(try await at3.createContact(emailAddress: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactList.Contacts.List.listContacts(filter:pageSize:nextToken:attributesToGet:)", expected: 13) {
                do { Benchmark.consume(try await at4.listContacts()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactList.EmailAddress.deleteContact()", expected: 8) {
                do { Benchmark.consume(try await at5.deleteContact()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactList.EmailAddress.getContact()", expected: 9) {
                do { Benchmark.consume(try await at5.getContact()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactList.EmailAddress.updateContact(topicPreferences:unsubscribeAll:attributesData:defaultSubscriptionStatus:)", expected: 13) {
                do { Benchmark.consume(try await at5.updateContact()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactLists.createContactList(contactListName:topics:description:tags:attributesSchema:)", expected: 11) {
                do { Benchmark.consume(try await at6.createContactList(contactListName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ContactLists.listContactLists(pageSize:nextToken:)", expected: 4) {
                do { Benchmark.consume(try await at6.listContactLists()) } catch {}
            }
            await Self.record(
                "Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates.createCustomVerificationEmailTemplate(templateName:fromEmailAddress:templateSubject:templateContent:successRedirectionUrl:failureRedirectionUrl:tags:)",
                expected: 15
            ) {
                do {
                    Benchmark.consume(
                        try await at7.createCustomVerificationEmailTemplate(
                            templateName: "value",
                            fromEmailAddress: "value",
                            templateSubject: "value",
                            templateContent: "value",
                            successRedirectionUrl: "value",
                            failureRedirectionUrl: "value"
                        )
                    )
                } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates.listCustomVerificationEmailTemplates(nextToken:pageSize:)", expected: 5) {
                do { Benchmark.consume(try await at7.listCustomVerificationEmailTemplates()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates.Item.deleteCustomVerificationEmailTemplate()", expected: 6) {
                do { Benchmark.consume(try await at8.deleteCustomVerificationEmailTemplate()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates.Item.getCustomVerificationEmailTemplate()", expected: 6) {
                do { Benchmark.consume(try await at8.getCustomVerificationEmailTemplate()) } catch {}
            }
            await Self.record(
                "Amazon.SES.Path.V2.Email.CustomVerificationEmailTemplates.Item.updateCustomVerificationEmailTemplate(fromEmailAddress:templateSubject:templateContent:successRedirectionUrl:failureRedirectionUrl:)",
                expected: 15
            ) {
                do {
                    Benchmark.consume(
                        try await at8.updateCustomVerificationEmailTemplate(
                            fromEmailAddress: "value",
                            templateSubject: "value",
                            templateContent: "value",
                            successRedirectionUrl: "value",
                            failureRedirectionUrl: "value"
                        )
                    )
                } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DedicatedIpPools.createDedicatedIpPool(poolName:tags:scalingMode:)", expected: 11) {
                do { Benchmark.consume(try await at9.createDedicatedIpPool(poolName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DedicatedIpPools.listDedicatedIpPools(nextToken:pageSize:)", expected: 5) {
                do { Benchmark.consume(try await at9.listDedicatedIpPools()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DedicatedIps.getDedicatedIps(poolName:nextToken:pageSize:)", expected: 4) {
                do { Benchmark.consume(try await at10.getDedicatedIps()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain 3`() async {
            let at0 = Self.path.v2.email.deliverabilityDashboard
            let at1 = Self.path.v2.email.deliverabilityDashboard.blacklistReport
            let at2 = Self.path.v2.email.deliverabilityDashboard.campaign("value")
            let at3 = Self.path.v2.email.deliverabilityDashboard.domain("value")
            let at4 = Self.path.v2.email.deliverabilityDashboard.report("value")
            let at5 = Self.path.v2.email.deliverabilityDashboard.subscribedDomain("value").campaigns
            let at6 = Self.path.v2.email.deliverabilityDashboard.test
            let at7 = Self.path.v2.email.deliverabilityDashboard.testReports
            let at8 = Self.path.v2.email.emailAddressInsights
            let at9 = Self.path.v2.email.emailIdentity("value")
            let at10 = Self.path.v2.email.emailIdentity("value").configurationSet
            let at11 = Self.path.v2.email.emailIdentity("value").dkim
            let at12 = Self.path.v2.email.emailIdentity("value").dkim.signing
            let at13 = Self.path.v2.email.emailIdentity("value").feedback
            let at14 = Self.path.v2.email.emailIdentity("value").mailFrom
            let at15 = Self.path.v2.email.emailIdentity("value").policies
            let at16 = Self.path.v2.email.emailIdentity("value").policy("value")
            await Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.getDeliverabilityDashboardOptions()", expected: 5) {
                do { Benchmark.consume(try await at0.getDeliverabilityDashboardOptions()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.putDeliverabilityDashboardOption(dashboardEnabled:subscribedDomains:)", expected: 12) {
                do { Benchmark.consume(try await at0.putDeliverabilityDashboardOption(dashboardEnabled: false)) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.BlacklistReport.getBlacklistReports(blacklistItemNames:)", expected: 6) {
                do { Benchmark.consume(try await at1.getBlacklistReports(blacklistItemNames: [])) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Campaign.getDomainDeliverabilityCampaign()", expected: 7) {
                do { Benchmark.consume(try await at2.getDomainDeliverabilityCampaign()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Domain.getDomainStatisticsReport(startDate:endDate:)", expected: 17) {
                do { Benchmark.consume(try await at3.getDomainStatisticsReport(startDate: .init(text: "2026-01-01T00:00:00Z"), endDate: .init(text: "2026-01-01T00:00:00Z"))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Report.getDeliverabilityTestReport()", expected: 7) {
                do { Benchmark.consume(try await at4.getDeliverabilityTestReport()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.SubscribedDomain.Campaigns.listDomainDeliverabilityCampaigns(startDate:endDate:nextToken:pageSize:)", expected: 18) {
                do { Benchmark.consume(try await at5.listDomainDeliverabilityCampaigns(startDate: .init(text: "2026-01-01T00:00:00Z"), endDate: .init(text: "2026-01-01T00:00:00Z"))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.Test.createDeliverabilityTestReport(fromEmailAddress:content:reportName:tags:)", expected: 15) {
                do { Benchmark.consume(try await at6.createDeliverabilityTestReport(fromEmailAddress: "value", content: .init())) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.DeliverabilityDashboard.TestReports.listDeliverabilityTestReports(nextToken:pageSize:)", expected: 5) {
                do { Benchmark.consume(try await at7.listDeliverabilityTestReports()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailAddressInsights.getEmailAddressInsights(emailAddress:)", expected: 11) {
                do { Benchmark.consume(try await at8.getEmailAddressInsights(emailAddress: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.createDnsSetupUrl(dkim:mailFrom:dmarc:tracking:bimi:)", expected: 14) {
                do { Benchmark.consume(try await at9.createDnsSetupUrl()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.deleteEmailIdentity()", expected: 5) {
                do { Benchmark.consume(try await at9.deleteEmailIdentity()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.getEmailIdentity()", expected: 7) {
                do { Benchmark.consume(try await at9.getEmailIdentity()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.ConfigurationSet.putEmailIdentityConfigurationSetAttributes(configurationSetName:)", expected: 12) {
                do { Benchmark.consume(try await at10.putEmailIdentityConfigurationSetAttributes()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.Dkim.putEmailIdentityDkimAttributes(signingEnabled:)", expected: 12) {
                do { Benchmark.consume(try await at11.putEmailIdentityDkimAttributes()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.Dkim.Signing.putEmailIdentityDkimSigningAttributes(signingAttributesOrigin:signingAttributes:)", expected: 14) {
                do { Benchmark.consume(try await at12.putEmailIdentityDkimSigningAttributes(signingAttributesOrigin: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.Feedback.putEmailIdentityFeedbackAttributes(emailForwardingEnabled:)", expected: 12) {
                do { Benchmark.consume(try await at13.putEmailIdentityFeedbackAttributes()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.MailFrom.putEmailIdentityMailFromAttributes(mailFromDomain:behaviorOnMxFailure:)", expected: 12) {
                do { Benchmark.consume(try await at14.putEmailIdentityMailFromAttributes()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.Policies.getEmailIdentityPolicies()", expected: 7) {
                do { Benchmark.consume(try await at15.getEmailIdentityPolicies()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.Policy.createEmailIdentityPolicy(policy:)", expected: 14) {
                do { Benchmark.consume(try await at16.createEmailIdentityPolicy(policy: "value")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain 4`() async {
            let at0 = Self.path.v2.email.emailIdentity("value").policy("value")
            let at1 = Self.path.v2.email.endpoint("value")
            let at2 = Self.path.v2.email.exportJobs
            let at3 = Self.path.v2.email.exportJobs.callAsFunction("value")
            let at4 = Self.path.v2.email.exportJobs.callAsFunction("value").cancel
            let at5 = Self.path.v2.email.identities
            let at6 = Self.path.v2.email.identity.certificates
            let at7 = Self.path.v2.email.identity.certificates.delete
            let at8 = Self.path.v2.email.identity.certificates.list
            let at9 = Self.path.v2.email.importJobs
            let at10 = Self.path.v2.email.importJobs.callAsFunction("value")
            let at11 = Self.path.v2.email.importJobs.list
            let at12 = Self.path.v2.email.ip("value")
            let at13 = Self.path.v2.email.ip("value").pool
            let at14 = Self.path.v2.email.ip("value").warmup
            let at15 = Self.path.v2.email.listConfigurationSets
            let at16 = Self.path.v2.email.listExportJobs
            let at17 = Self.path.v2.email.listIdentities
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.Policy.deleteEmailIdentityPolicy()", expected: 8) {
                do { Benchmark.consume(try await at0.deleteEmailIdentityPolicy()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.EmailIdentity.Policy.updateEmailIdentityPolicy(policy:)", expected: 14) {
                do { Benchmark.consume(try await at0.updateEmailIdentityPolicy(policy: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Endpoint.deleteMultiRegionEndpoint()", expected: 6) {
                do { Benchmark.consume(try await at1.deleteMultiRegionEndpoint()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Endpoint.getMultiRegionEndpoint()", expected: 6) {
                do { Benchmark.consume(try await at1.getMultiRegionEndpoint()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ExportJobs.createExportJob(exportDataSource:exportDestination:)", expected: 14) {
                do { Benchmark.consume(try await at2.createExportJob(exportDataSource: .init(), exportDestination: .init(dataFormat: .init(rawValue: "value")))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ExportJobs.Item.getExportJob()", expected: 7) {
                do { Benchmark.consume(try await at3.getExportJob()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ExportJobs.Item.Cancel.cancelExportJob()", expected: 7) {
                do { Benchmark.consume(try await at4.cancelExportJob()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Identities.createEmailIdentity(emailIdentity:tags:dkimSigningAttributes:configurationSetName:)", expected: 13) {
                do { Benchmark.consume(try await at5.createEmailIdentity(emailIdentity: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Identity.Certificates.associateEmailIdentityCertificate(emailIdentity:certificateArn:fromAddress:)", expected: 11) {
                do { Benchmark.consume(try await at6.associateEmailIdentityCertificate(emailIdentity: "value", certificateArn: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Identity.Certificates.Delete.disassociateEmailIdentityCertificate(emailIdentity:fromAddress:)", expected: 11) {
                do { Benchmark.consume(try await at7.disassociateEmailIdentityCertificate(emailIdentity: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Identity.Certificates.List.listEmailIdentityCertificates(emailIdentity:nextToken:pageSize:)", expected: 11) {
                do { Benchmark.consume(try await at8.listEmailIdentityCertificates(emailIdentity: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ImportJobs.createImportJob(importDestination:importDataSource:)", expected: 13) {
                do { Benchmark.consume(try await at9.createImportJob(importDestination: .init(), importDataSource: .init(s3Url: "value", dataFormat: .init(rawValue: "value")))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ImportJobs.Item.getImportJob()", expected: 6) {
                do { Benchmark.consume(try await at10.getImportJob()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ImportJobs.List.listImportJobs(importDestinationType:nextToken:pageSize:)", expected: 9) {
                do { Benchmark.consume(try await at11.listImportJobs()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Ip.getDedicatedIp()", expected: 5) {
                do { Benchmark.consume(try await at12.getDedicatedIp()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Ip.Pool.putDedicatedIpInPool(destinationPoolName:)", expected: 14) {
                do { Benchmark.consume(try await at13.putDedicatedIpInPool(destinationPoolName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Ip.Warmup.putDedicatedIpWarmupAttributes(warmupPercentage:)", expected: 13) {
                do { Benchmark.consume(try await at14.putDedicatedIpWarmupAttributes(warmupPercentage: 0)) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ListConfigurationSets.listConfigurationSets(filter:nextToken:pageSize:)", expected: 10) {
                do { Benchmark.consume(try await at15.listConfigurationSets()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ListExportJobs.listExportJobs(nextToken:pageSize:exportSourceType:jobStatus:)", expected: 10) {
                do { Benchmark.consume(try await at16.listExportJobs()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.ListIdentities.listEmailIdentities(filter:nextToken:pageSize:)", expected: 9) {
                do { Benchmark.consume(try await at17.listEmailIdentities()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain 5`() async {
            let at0 = Self.path.v2.email.message("value")
            let at1 = Self.path.v2.email.metrics.batch
            let at2 = Self.path.v2.email.multiRegionEndpoints
            let at3 = Self.path.v2.email.outboundBulkEmails
            let at4 = Self.path.v2.email.outboundCustomVerificationEmails
            let at5 = Self.path.v2.email.outboundEmails
            let at6 = Self.path.v2.email.pool("value")
            let at7 = Self.path.v2.email.pool("value").scaling
            let at8 = Self.path.v2.email.reputation.entities
            let at9 = Self.path.v2.email.reputation.reputationEntityReference("value", "value")
            let at10 = Self.path.v2.email.reputation.reputationEntityReference("value", "value").customerManagedStatus
            let at11 = Self.path.v2.email.reputation.reputationEntityReference("value", "value").policy
            let at12 = Self.path.v2.email.resources.tenants.list
            let at13 = Self.path.v2.email.suppression.addresses
            let at14 = Self.path.v2.email.suppression.emailAddress("value")
            let at15 = Self.path.v2.email.tags
            await Self.record("Amazon.SES.Path.V2.Email.Message.getMessageInsights()", expected: 5) {
                do { Benchmark.consume(try await at0.getMessageInsights()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Metrics.Batch.batchGetMetricData(queries:)", expected: 10) {
                do { Benchmark.consume(try await at1.batchGetMetricData(queries: [])) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.MultiRegionEndpoints.createMultiRegionEndpoint(endpointName:details:tags:)", expected: 12) {
                do { Benchmark.consume(try await at2.createMultiRegionEndpoint(endpointName: "value", details: .init(routesDetails: []))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.MultiRegionEndpoints.listMultiRegionEndpoints(nextToken:pageSize:)", expected: 5) {
                do { Benchmark.consume(try await at2.listMultiRegionEndpoints()) } catch {}
            }
            await Self.record(
                "Amazon.SES.Path.V2.Email.OutboundBulkEmails.sendBulkEmail(defaultContent:bulkEmailEntries:fromEmailAddress:fromEmailAddressIdentityArn:replyToAddresses:feedbackForwardingEmailAddress:feedbackForwardingEmailAddressIdentityArn:defaultEmailTags:configurationSetName:endpointId:tenantName:configurationOverrides:)",
                expected: 14
            ) {
                do { Benchmark.consume(try await at3.sendBulkEmail(defaultContent: .init(), bulkEmailEntries: [])) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.OutboundCustomVerificationEmails.sendCustomVerificationEmail(emailAddress:templateName:configurationSetName:)", expected: 12) {
                do { Benchmark.consume(try await at4.sendCustomVerificationEmail(emailAddress: "value", templateName: "value")) } catch {}
            }
            await Self.record(
                "Amazon.SES.Path.V2.Email.OutboundEmails.sendEmail(content:fromEmailAddress:fromEmailAddressIdentityArn:destination:replyToAddresses:feedbackForwardingEmailAddress:feedbackForwardingEmailAddressIdentityArn:emailTags:configurationSetName:endpointId:tenantName:listManagementOptions:configurationOverrides:)",
                expected: 13
            ) {
                do { Benchmark.consume(try await at5.sendEmail(content: .init())) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Pool.deleteDedicatedIpPool()", expected: 6) {
                do { Benchmark.consume(try await at6.deleteDedicatedIpPool()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Pool.getDedicatedIpPool()", expected: 6) {
                do { Benchmark.consume(try await at6.getDedicatedIpPool()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Pool.Scaling.putDedicatedIpPoolScalingAttributes(scalingMode:)", expected: 14) {
                do { Benchmark.consume(try await at7.putDedicatedIpPoolScalingAttributes(scalingMode: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Reputation.Entities.listReputationEntities(filter:nextToken:pageSize:)", expected: 9) {
                do { Benchmark.consume(try await at8.listReputationEntities()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.getReputationEntity()", expected: 7) {
                do { Benchmark.consume(try await at9.getReputationEntity()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.CustomerManagedStatus.updateReputationEntityCustomerManagedStatus(sendingStatus:)", expected: 15) {
                do { Benchmark.consume(try await at10.updateReputationEntityCustomerManagedStatus(sendingStatus: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Reputation.ReputationEntityReference.Policy.updateReputationEntityPolicy(reputationEntityPolicy:)", expected: 15) {
                do { Benchmark.consume(try await at11.updateReputationEntityPolicy(reputationEntityPolicy: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Resources.Tenants.List.listResourceTenants(resourceArn:pageSize:nextToken:)", expected: 10) {
                do { Benchmark.consume(try await at12.listResourceTenants(resourceArn: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Suppression.Addresses.listSuppressedDestinations(tenantName:reason:startDate:endDate:nextToken:pageSize:)", expected: 6) {
                do { Benchmark.consume(try await at13.listSuppressedDestinations()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Suppression.Addresses.putSuppressedDestination(emailAddress:reason:tenantName:)", expected: 11) {
                do { Benchmark.consume(try await at13.putSuppressedDestination(emailAddress: "value", reason: .init(rawValue: "value"))) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Suppression.EmailAddress.deleteSuppressedDestination(tenantName:)", expected: 5) {
                do { Benchmark.consume(try await at14.deleteSuppressedDestination()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Suppression.EmailAddress.getSuppressedDestination(tenantName:)", expected: 5) {
                do { Benchmark.consume(try await at14.getSuppressedDestination()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tags.listTagsForResource(resourceArn:)", expected: 9) {
                do { Benchmark.consume(try await at15.listTagsForResource(resourceArn: "value")) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain 6`() async {
            let at0 = Self.path.v2.email.tags
            let at1 = Self.path.v2.email.templates
            let at2 = Self.path.v2.email.templates.callAsFunction("value")
            let at3 = Self.path.v2.email.tenant.suppression
            let at4 = Self.path.v2.email.tenants
            let at5 = Self.path.v2.email.tenants.delete
            let at6 = Self.path.v2.email.tenants.get
            let at7 = Self.path.v2.email.tenants.list
            let at8 = Self.path.v2.email.tenants.resources
            let at9 = Self.path.v2.email.tenants.resources.delete
            let at10 = Self.path.v2.email.tenants.resources.list
            let at11 = Self.path.v2.email.updateConfigurationSets
            let at12 = Self.path.v2.email.vdm.health
            let at13 = Self.path.v2.email.vdm.recommendation("value")
            await Self.record("Amazon.SES.Path.V2.Email.Tags.tagResource(resourceArn:tags:)", expected: 11) {
                do { Benchmark.consume(try await at0.tagResource(resourceArn: "value", tags: [])) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tags.untagResource(resourceArn:tagKeys:)", expected: 9) {
                do { Benchmark.consume(try await at0.untagResource(resourceArn: "value", tagKeys: [])) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Templates.createEmailTemplate(templateName:templateContent:tags:)", expected: 11) {
                do { Benchmark.consume(try await at1.createEmailTemplate(templateName: "value", templateContent: .init())) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Templates.listEmailTemplates(nextToken:pageSize:)", expected: 4) {
                do { Benchmark.consume(try await at1.listEmailTemplates()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Templates.Item.deleteEmailTemplate()", expected: 5) {
                do { Benchmark.consume(try await at2.deleteEmailTemplate()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Templates.Item.getEmailTemplate()", expected: 5) {
                do { Benchmark.consume(try await at2.getEmailTemplate()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Templates.Item.testRenderEmailTemplate(templateData:)", expected: 13) {
                do { Benchmark.consume(try await at2.testRenderEmailTemplate(templateData: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Templates.Item.updateEmailTemplate(templateContent:)", expected: 11) {
                do { Benchmark.consume(try await at2.updateEmailTemplate(templateContent: .init())) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tenant.Suppression.putTenantSuppressionAttributes(tenantName:suppressedReasons:suppressionScope:)", expected: 10) {
                do { Benchmark.consume(try await at3.putTenantSuppressionAttributes(tenantName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tenants.createTenant(tenantName:tags:suppressionAttributes:)", expected: 11) {
                do { Benchmark.consume(try await at4.createTenant(tenantName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tenants.Delete.deleteTenant(tenantName:)", expected: 10) {
                do { Benchmark.consume(try await at5.deleteTenant(tenantName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tenants.Get.getTenant(tenantName:)", expected: 10) {
                do { Benchmark.consume(try await at6.getTenant(tenantName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tenants.List.listTenants(filter:nextToken:pageSize:)", expected: 9) {
                do { Benchmark.consume(try await at7.listTenants()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tenants.Resources.createTenantResourceAssociation(tenantName:resourceArn:)", expected: 11) {
                do { Benchmark.consume(try await at8.createTenantResourceAssociation(tenantName: "value", resourceArn: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tenants.Resources.Delete.deleteTenantResourceAssociation(tenantName:resourceArn:)", expected: 11) {
                do { Benchmark.consume(try await at9.deleteTenantResourceAssociation(tenantName: "value", resourceArn: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Tenants.Resources.List.listTenantResources(tenantName:filter:pageSize:nextToken:)", expected: 10) {
                do { Benchmark.consume(try await at10.listTenantResources(tenantName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.UpdateConfigurationSets.updateConfigurationSet(configurationSetName:messageSecurityOptions:trackingOptions:contactListOptions:)", expected: 14)
            {
                do { Benchmark.consume(try await at11.updateConfigurationSet(configurationSetName: "value")) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Vdm.Health.getHealth()", expected: 4) {
                do { Benchmark.consume(try await at12.getHealth()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Vdm.Recommendation.getRecommendation()", expected: 6) {
                do { Benchmark.consume(try await at13.getRecommendation()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Vdm.Recommendation.updateRecommendation(status:)", expected: 10) {
                do { Benchmark.consume(try await at13.updateRecommendation()) } catch {}
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `Calls of the chain 7`() async {
            let at0 = Self.path.v2.email.vdm.recommendation("value").events.list
            let at1 = Self.path.v2.email.vdm.recommendations
            await Self.record("Amazon.SES.Path.V2.Email.Vdm.Recommendation.Events.List.listRecommendationEvents(type:sortOrder:nextToken:pageSize:)", expected: 12) {
                do { Benchmark.consume(try await at0.listRecommendationEvents()) } catch {}
            }
            await Self.record("Amazon.SES.Path.V2.Email.Vdm.Recommendations.listRecommendations(filter:nextToken:pageSize:)", expected: 9) {
                do { Benchmark.consume(try await at1.listRecommendations()) } catch {}
            }
        }
    }
#endif
