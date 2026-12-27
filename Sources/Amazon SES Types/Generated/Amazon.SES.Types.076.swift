import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDedicatedIpsResponse: Hashable, Sendable, JSON.Coded {
        @Named("DedicatedIps")
        public var dedicatedIps: [Amazon.SES.DedicatedIp]?
        @Named("NextToken")
        public var nextToken: String?

        public init(dedicatedIps: [Amazon.SES.DedicatedIp]? = nil, nextToken: String? = nil) {
            self.dedicatedIps = dedicatedIps
            self.nextToken = nextToken
        }
    }
}
