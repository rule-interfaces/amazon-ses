import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBlacklistReportsResponse: Hashable, Sendable, JSON.Coded {
        @Named("BlacklistReport")
        public var blacklistReport: [String: [Amazon.SES.BlacklistEntry]]

        public init(blacklistReport: [String: [Amazon.SES.BlacklistEntry]]) {
            self.blacklistReport = blacklistReport
        }
    }
}
