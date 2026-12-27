import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        @Named("ToAddresses")
        public var toAddresses: [String]?
        @Named("CcAddresses")
        public var ccAddresses: [String]?
        @Named("BccAddresses")
        public var bccAddresses: [String]?

        public init(toAddresses: [String]? = nil, ccAddresses: [String]? = nil, bccAddresses: [String]? = nil) {
            self.toAddresses = toAddresses
            self.ccAddresses = ccAddresses
            self.bccAddresses = bccAddresses
        }
    }
}
