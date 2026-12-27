import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkEmailEntry: Hashable, Sendable, JSON.Coded {
        @Named("Destination")
        public var destination: Amazon.SES.Destination
        @Named("ReplacementTags")
        public var replacementTags: [Amazon.SES.MessageTag]?
        @Named("ReplacementEmailContent")
        public var replacementEmailContent: Amazon.SES.ReplacementEmailContent?
        @Named("ReplacementHeaders")
        public var replacementHeaders: [Amazon.SES.MessageHeader]?

        public init(
            destination: Amazon.SES.Destination,
            replacementTags: [Amazon.SES.MessageTag]? = nil,
            replacementEmailContent: Amazon.SES.ReplacementEmailContent? = nil,
            replacementHeaders: [Amazon.SES.MessageHeader]? = nil
        ) {
            self.destination = destination
            self.replacementTags = replacementTags
            self.replacementEmailContent = replacementEmailContent
            self.replacementHeaders = replacementHeaders
        }
    }
}
