import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionValidationAttributes: Hashable, Sendable, JSON.Coded {
        @Named("ConditionThreshold")
        public var conditionThreshold: Amazon.SES.SuppressionConditionThreshold

        public init(conditionThreshold: Amazon.SES.SuppressionConditionThreshold) {
            self.conditionThreshold = conditionThreshold
        }
    }
}
