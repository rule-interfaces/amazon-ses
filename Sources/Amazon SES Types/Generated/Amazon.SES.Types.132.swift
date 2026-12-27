import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainDeliverabilityCampaign: Hashable, Sendable, JSON.Coded {
        @Named("CampaignId")
        public var campaignId: String?
        @Named("ImageUrl")
        public var imageUrl: String?
        @Named("Subject")
        public var subject: String?
        @Named("FromAddress")
        public var fromAddress: String?
        @Named("SendingIps")
        public var sendingIps: [String]?
        @Named("FirstSeenDateTime")
        public var firstSeenDateTime: Double?
        @Named("LastSeenDateTime")
        public var lastSeenDateTime: Double?
        @Named("InboxCount")
        public var inboxCount: Int64?
        @Named("SpamCount")
        public var spamCount: Int64?
        @Named("ReadRate")
        public var readRate: Double?
        @Named("DeleteRate")
        public var deleteRate: Double?
        @Named("ReadDeleteRate")
        public var readDeleteRate: Double?
        @Named("ProjectedVolume")
        public var projectedVolume: Int64?
        @Named("Esps")
        public var esps: [String]?

        public init(
            campaignId: String? = nil,
            imageUrl: String? = nil,
            subject: String? = nil,
            fromAddress: String? = nil,
            sendingIps: [String]? = nil,
            firstSeenDateTime: Double? = nil,
            lastSeenDateTime: Double? = nil,
            inboxCount: Int64? = nil,
            spamCount: Int64? = nil,
            readRate: Double? = nil,
            deleteRate: Double? = nil,
            readDeleteRate: Double? = nil,
            projectedVolume: Int64? = nil,
            esps: [String]? = nil
        ) {
            self.campaignId = campaignId
            self.imageUrl = imageUrl
            self.subject = subject
            self.fromAddress = fromAddress
            self.sendingIps = sendingIps
            self.firstSeenDateTime = firstSeenDateTime
            self.lastSeenDateTime = lastSeenDateTime
            self.inboxCount = inboxCount
            self.spamCount = spamCount
            self.readRate = readRate
            self.deleteRate = deleteRate
            self.readDeleteRate = readDeleteRate
            self.projectedVolume = projectedVolume
            self.esps = esps
        }
    }
}
