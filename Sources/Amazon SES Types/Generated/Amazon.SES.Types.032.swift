import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDedicatedIpPoolResponse: Hashable, Sendable, JSON.Coded {
        @Named("DedicatedIpPool")
        public var dedicatedIpPool: Amazon.SES.DedicatedIpPool?

        public init(dedicatedIpPool: Amazon.SES.DedicatedIpPool? = nil) {
            self.dedicatedIpPool = dedicatedIpPool
        }
    }
}
