import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountResponse: Hashable, Sendable, JSON.Coded {
        @Named("DedicatedIpAutoWarmupEnabled")
        public var dedicatedIpAutoWarmupEnabled: Bool?
        @Named("EnforcementStatus")
        public var enforcementStatus: String?
        @Named("ProductionAccessEnabled")
        public var productionAccessEnabled: Bool?
        @Named("SendQuota")
        public var sendQuota: Amazon.SES.SendQuota?
        @Named("SendingEnabled")
        public var sendingEnabled: Bool?
        @Named("SuppressionAttributes")
        public var suppressionAttributes: Amazon.SES.SuppressionAttributes?
        @Named("Details")
        public var details: Amazon.SES.AccountDetails?
        @Named("VdmAttributes")
        public var vdmAttributes: Amazon.SES.VdmAttributes?
        @Named("PricingAttributes")
        public var pricingAttributes: Amazon.SES.PricingAttributes?
        @Named("DeliveryAttributes")
        public var deliveryAttributes: Amazon.SES.DeliveryAttributes?

        public init(
            dedicatedIpAutoWarmupEnabled: Bool? = nil,
            enforcementStatus: String? = nil,
            productionAccessEnabled: Bool? = nil,
            sendQuota: Amazon.SES.SendQuota? = nil,
            sendingEnabled: Bool? = nil,
            suppressionAttributes: Amazon.SES.SuppressionAttributes? = nil,
            details: Amazon.SES.AccountDetails? = nil,
            vdmAttributes: Amazon.SES.VdmAttributes? = nil,
            pricingAttributes: Amazon.SES.PricingAttributes? = nil,
            deliveryAttributes: Amazon.SES.DeliveryAttributes? = nil
        ) {
            self.dedicatedIpAutoWarmupEnabled = dedicatedIpAutoWarmupEnabled
            self.enforcementStatus = enforcementStatus
            self.productionAccessEnabled = productionAccessEnabled
            self.sendQuota = sendQuota
            self.sendingEnabled = sendingEnabled
            self.suppressionAttributes = suppressionAttributes
            self.details = details
            self.vdmAttributes = vdmAttributes
            self.pricingAttributes = pricingAttributes
            self.deliveryAttributes = deliveryAttributes
        }
    }
}
