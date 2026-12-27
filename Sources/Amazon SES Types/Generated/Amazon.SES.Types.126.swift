import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RawMessage: Hashable, Sendable, JSON.Coded {
        @Named("Data")
        public var data: IETF.RFC.`4648`.Base64.Bytes

        public init(data: IETF.RFC.`4648`.Base64.Bytes) {
            self.data = data
        }
    }
}
