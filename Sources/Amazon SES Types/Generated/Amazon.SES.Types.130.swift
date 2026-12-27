import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlacementStatistics: Hashable, Sendable, JSON.Coded {
        @Named("InboxPercentage")
        public var inboxPercentage: Double?
        @Named("SpamPercentage")
        public var spamPercentage: Double?
        @Named("MissingPercentage")
        public var missingPercentage: Double?
        @Named("SpfPercentage")
        public var spfPercentage: Double?
        @Named("DkimPercentage")
        public var dkimPercentage: Double?

        public init(inboxPercentage: Double? = nil, spamPercentage: Double? = nil, missingPercentage: Double? = nil, spfPercentage: Double? = nil, dkimPercentage: Double? = nil) {
            self.inboxPercentage = inboxPercentage
            self.spamPercentage = spamPercentage
            self.missingPercentage = missingPercentage
            self.spfPercentage = spfPercentage
            self.dkimPercentage = dkimPercentage
        }
    }
}
