import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnsDestination: Hashable, Sendable, JSON.Coded {
        @Named("TopicArn")
        public var topicArn: String

        public init(topicArn: String) {
            self.topicArn = topicArn
        }
    }
}
