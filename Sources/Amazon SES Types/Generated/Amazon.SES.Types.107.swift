import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KinesisFirehoseDestination: Hashable, Sendable, JSON.Coded {
        @Named("IamRoleArn")
        public var iamRoleArn: String
        @Named("DeliveryStreamArn")
        public var deliveryStreamArn: String

        public init(iamRoleArn: String, deliveryStreamArn: String) {
            self.iamRoleArn = iamRoleArn
            self.deliveryStreamArn = deliveryStreamArn
        }
    }
}
