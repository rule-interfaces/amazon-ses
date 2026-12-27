import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendQuota: Hashable, Sendable, JSON.Coded {
        @Named("Max24HourSend")
        public var max24HourSend: Double?
        @Named("MaxSendRate")
        public var maxSendRate: Double?
        @Named("SentLast24Hours")
        public var sentLast24Hours: Double?

        public init(max24HourSend: Double? = nil, maxSendRate: Double? = nil, sentLast24Hours: Double? = nil) {
            self.max24HourSend = max24HourSend
            self.maxSendRate = maxSendRate
            self.sentLast24Hours = sentLast24Hours
        }
    }
}
