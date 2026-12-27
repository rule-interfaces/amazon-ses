import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTagsForResourceResponse: Hashable, Sendable, JSON.Coded {
        @Named("Tags")
        public var tags: [Amazon.SES.Tag]

        public init(tags: [Amazon.SES.Tag]) {
            self.tags = tags
        }
    }
}
