import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlacklistEntry: Hashable, Sendable, JSON.Coded {
        @Named("RblName")
        public var rblName: String?
        @Named("ListingTime")
        public var listingTime: Double?
        @Named("Description")
        public var description: String?

        public init(rblName: String? = nil, listingTime: Double? = nil, description: String? = nil) {
            self.rblName = rblName
            self.listingTime = listingTime
            self.description = description
        }
    }
}
