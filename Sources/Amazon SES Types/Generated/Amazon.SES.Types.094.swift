import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendBulkEmailResponse: Hashable, Sendable, JSON.Coded {
        @Named("BulkEmailEntryResults")
        public var bulkEmailEntryResults: [Amazon.SES.BulkEmailEntryResult]

        public init(bulkEmailEntryResults: [Amazon.SES.BulkEmailEntryResult]) {
            self.bulkEmailEntryResults = bulkEmailEntryResults
        }
    }
}
