import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VolumeStatistics: Hashable, Sendable, JSON.Coded {
        @Named("InboxRawCount")
        public var inboxRawCount: Int64?
        @Named("SpamRawCount")
        public var spamRawCount: Int64?
        @Named("ProjectedInbox")
        public var projectedInbox: Int64?
        @Named("ProjectedSpam")
        public var projectedSpam: Int64?

        public init(inboxRawCount: Int64? = nil, spamRawCount: Int64? = nil, projectedInbox: Int64? = nil, projectedSpam: Int64? = nil) {
            self.inboxRawCount = inboxRawCount
            self.spamRawCount = spamRawCount
            self.projectedInbox = projectedInbox
            self.projectedSpam = projectedSpam
        }
    }
}
