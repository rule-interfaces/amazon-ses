import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSetupRecords: Hashable, Sendable, JSON.Coded {
        @Named("Dkim")
        public var dkim: Amazon.SES.DnsSetupRecordsResult?
        @Named("MailFrom")
        public var mailFrom: Amazon.SES.DnsSetupRecordsResult?
        @Named("Dmarc")
        public var dmarc: Amazon.SES.DnsSetupRecordsResult?
        @Named("Tracking")
        public var tracking: Amazon.SES.DnsSetupRecordsResult?
        @Named("Bimi")
        public var bimi: Amazon.SES.DnsSetupRecordsResult?

        public init(
            dkim: Amazon.SES.DnsSetupRecordsResult? = nil,
            mailFrom: Amazon.SES.DnsSetupRecordsResult? = nil,
            dmarc: Amazon.SES.DnsSetupRecordsResult? = nil,
            tracking: Amazon.SES.DnsSetupRecordsResult? = nil,
            bimi: Amazon.SES.DnsSetupRecordsResult? = nil
        ) {
            self.dkim = dkim
            self.mailFrom = mailFrom
            self.dmarc = dmarc
            self.tracking = tracking
            self.bimi = bimi
        }
    }
}
