import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDedicatedIpResponse: Hashable, Sendable, JSON.Coded {
        @Named("DedicatedIp")
        public var dedicatedIp: Amazon.SES.DedicatedIp?

        public init(dedicatedIp: Amazon.SES.DedicatedIp? = nil) {
            self.dedicatedIp = dedicatedIp
        }
    }
}
