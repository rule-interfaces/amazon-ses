import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainIspPlacement: Hashable, Sendable, JSON.Coded {
        @Named("IspName")
        public var ispName: String?
        @Named("InboxRawCount")
        public var inboxRawCount: Int64?
        @Named("SpamRawCount")
        public var spamRawCount: Int64?
        @Named("InboxPercentage")
        public var inboxPercentage: Double?
        @Named("SpamPercentage")
        public var spamPercentage: Double?

        public init(ispName: String? = nil, inboxRawCount: Int64? = nil, spamRawCount: Int64? = nil, inboxPercentage: Double? = nil, spamPercentage: Double? = nil) {
            self.ispName = ispName
            self.inboxRawCount = inboxRawCount
            self.spamRawCount = spamRawCount
            self.inboxPercentage = inboxPercentage
            self.spamPercentage = spamPercentage
        }
    }
}
